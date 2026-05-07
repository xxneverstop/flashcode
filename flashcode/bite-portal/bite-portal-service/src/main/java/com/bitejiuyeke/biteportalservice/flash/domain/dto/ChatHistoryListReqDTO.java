package com.bitejiuyeke.biteportalservice.flash.domain.dto;

import com.bitejiuyeke.bitecommondomain.domain.dto.BasePageReqDTO;
import lombok.Data;

import java.io.Serializable;

@Data
public class ChatHistoryListReqDTO extends BasePageReqDTO implements Serializable {

    /**
     * 应用的主键Id
     */
    private Long appId;
}
