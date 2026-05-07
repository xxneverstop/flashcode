package com.bitejiuyeke.biteportalservice.flash.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.bitejiuyeke.biteportalservice.flash.domain.dto.AppDTO;
import com.bitejiuyeke.biteportalservice.flash.domain.dto.AppListReqDTO;
import com.bitejiuyeke.biteportalservice.flash.domain.entity.App;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;

@Mapper
public interface AppMapper extends BaseMapper<App> {
    Integer selectAppsCount(AppListReqDTO appListReqDTO);

    List<AppDTO> selectPage(AppListReqDTO appListReqDTO);
}
