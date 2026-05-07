package com.bitejiuyeke.biteportalservice.flash.agent.node;

import com.alibaba.cloud.ai.graph.OverAllState;
import com.alibaba.cloud.ai.graph.action.NodeAction;
import com.baomidou.mybatisplus.core.conditions.update.LambdaUpdateWrapper;
import com.bitejiuyeke.bitecommondomain.domain.R;
import com.bitejiuyeke.bitecommondomain.domain.ResultCode;
import com.bitejiuyeke.bitecommondomain.exception.ServiceException;
import com.bitejiuyeke.bitefileapi.domin.vo.FileVO;
import com.bitejiuyeke.bitefileapi.feign.FileFeignClient;
import com.bitejiuyeke.biteportalservice.flash.domain.entity.App;
import com.bitejiuyeke.biteportalservice.flash.domain.entity.SimpleMultipartFile;
import com.bitejiuyeke.biteportalservice.flash.eums.AppType;
import com.bitejiuyeke.biteportalservice.flash.mapper.AppMapper;
import com.bitejiuyeke.biteportalservice.flash.utils.SeleniumUtil;
import lombok.extern.slf4j.Slf4j;
import org.springframework.web.multipart.MultipartFile;

import java.io.File;
import java.io.FileInputStream;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.util.HashMap;
import java.util.Map;

@Slf4j
public class AppScreenshotAgent implements NodeAction {

    private FileFeignClient fileFeignClient;

    private AppMapper appMapper;

    public AppScreenshotAgent(FileFeignClient fileFeignClient, AppMapper appMapper) {
        this.fileFeignClient = fileFeignClient;
        this.appMapper = appMapper;
    }

    //借助Selenium完成应用截图
    @Override
    public Map<String, Object> apply(OverAllState state) throws Exception {
        log.info("--- 开始执行AppScreenshotAgent ---");
        Map<String, Object> result = new HashMap<>();
        try {
            Long appId = state.value("appId", Long.class).orElse(null);
            Boolean buildPreview = state.value("buildPreview", Boolean.class).orElse(null);
            if (!buildPreview) {
                throw new ServiceException("编译构建失败");
            }
            String previewUrl = state.value("previewUrl", String.class).orElse(null);
            //screenshotPath 截图并压缩后的图片地址
            String screenshotPath = SeleniumUtil.screenshot(previewUrl, SeleniumUtil.DEFAULT_COMPRESSION_QUALITY);
            MultipartFile file = new SimpleMultipartFile(
                    "AppHome",
                    new File(screenshotPath).getName(),
                    "image/jpeg",
                    new FileInputStream(screenshotPath)
            );
            R<FileVO> uploadResult = fileFeignClient.upload(file);
            if (uploadResult == null || uploadResult.getCode() != ResultCode.SUCCESS.getCode() || uploadResult.getData() == null) {
                throw new ServiceException("应用截图上传失败");
            }
            String ossUrl = uploadResult.getData().getUrl();
            log.info("--- 文件上传成功: {}---", uploadResult.getData());
            Files.deleteIfExists(Paths.get(screenshotPath)); //删除临时文件
            appMapper.update(new LambdaUpdateWrapper<App>()
                    .eq(App::getId, appId)
                    .set(App::getAppScreenshot, ossUrl));
            result.put("appScreenshot", true);
            result.put("status", "SUCCESS");
        } catch (Exception e) {
            result.put("appScreenshot", false);
            result.put("error", e.getMessage());
            result.put("status", "FAILED");
        }
        return result;
    }
}
