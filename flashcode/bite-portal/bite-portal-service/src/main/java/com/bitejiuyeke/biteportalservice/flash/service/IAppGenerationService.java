package com.bitejiuyeke.biteportalservice.flash.service;

import com.bitejiuyeke.biteportalservice.flash.domain.dto.AppEditDTO;
import com.bitejiuyeke.biteportalservice.flash.domain.dto.GenerateAppResDTO;

import java.util.List;

public interface IAppGenerationService {
    GenerateAppResDTO appGenerate(Long appId, String appDoc);

    GenerateAppResDTO appEdit(AppEditDTO appEditDTO);

    String vsCodeEdit(Long appId);

    Boolean completeEdit(Long appId);

    String deployApp(Long appId);
}
