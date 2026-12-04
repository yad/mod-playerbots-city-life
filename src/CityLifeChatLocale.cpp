/*
 * City Life
 * Copyright (C) 2026 iCore
 * SPDX-License-Identifier: GPL-2.0-or-later
 */

#include "CityLifeChatLocale.h"

#include "Common.h"
#include "DatabaseEnv.h"
#include "Log.h"
#include "Mgr/Text/PlayerbotTextMgr.h"
#include "QueryResult.h"

#include <unordered_map>

namespace
{
    std::unordered_map<std::string, std::string> LoadFrenchChatTranslations()
    {
        std::unordered_map<std::string, std::string> translations;
        if (!WorldDatabase.Query("SHOW TABLES LIKE 'city_life_chat_frfr'"))
        {
            LOG_INFO("module", "[CityLife] French chat table is missing; using English. "
                "Apply data/sql/manual/world_city_life_frfr.sql to enable frFR.");
            return translations;
        }

        QueryResult result = WorldDatabase.Query(
            "SELECT english_text,localized_text FROM city_life_chat_frfr");
        if (!result)
        {
            LOG_WARN("module", "[CityLife] French chat table is empty; using English.");
            return translations;
        }

        do
        {
            Field* fields = result->Fetch();
            translations.emplace(fields[0].Get<std::string>(), fields[1].Get<std::string>());
        } while (result->NextRow());

        LOG_INFO("module", "[CityLife] Loaded {} frFR chat translations.", translations.size());
        return translations;
    }
}

std::string CityLife::LocalizeChatText(std::string const& englishText)
{
    if (PlayerbotTextMgr::instance().GetLocalePriority() != LOCALE_frFR)
        return englishText;

    static std::unordered_map<std::string, std::string> const translations = LoadFrenchChatTranslations();
    auto const translation = translations.find(englishText);
    return translation != translations.end() ? translation->second : englishText;
}
