package com.bitejiuyeke.biteportalservice.flash.domain.dto;

import com.bitejiuyeke.bitecommoncore.utils.BeanCopyUtil;
import com.bitejiuyeke.biteportalservice.flash.domain.vo.RequirementsVO;
import lombok.Data;

@Data
public class RequirementsDTO {

    private Long appId;

    private String content;

    public RequirementsVO convertToVO() {
        RequirementsVO requirementsVO = new RequirementsVO();
        BeanCopyUtil.copyProperties(this, requirementsVO);
        return requirementsVO;
    }
}
