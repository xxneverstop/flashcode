package com.bitejiuyeke.biteportalservice.flash.service;

import com.bitejiuyeke.bitecommoncore.domain.dto.BasePageDTO;
import com.bitejiuyeke.biteportalservice.flash.domain.dto.*;

public interface IAppBasesService {
    BasePageDTO<AppDTO> listApps(AppListReqDTO appListReqDTO);

    AppDetailDTO detail(Long appId);

    BasePageDTO<ChatHistoryDTO> listChatHistory(ChatHistoryListReqDTO appListReqDTO);
}
