package com.bitejiuyeke.biteportalservice.flash.domain.dto;

import com.bitejiuyeke.bitecommondomain.domain.dto.BasePageReqDTO;
import lombok.Data;

import java.io.Serializable;

@Data
public class AppListReqDTO  extends BasePageReqDTO implements Serializable {

    private Integer appType;

    private Integer deployStatus;

    private Long userId;

    private int listType;
}
