Locales = {
    ja = { joined = '%s が入りました', left = '%s が出ていきました', on = '頭の上の名前を出します', off = '頭の上の名前を消しました', help = '頭の上の名前を出す・消す' },
    en = { joined = '%s joined', left = '%s left', on = 'Name tags on', off = 'Name tags off', help = 'Toggle name tags above players' },
}

function T(key, ...)
    local lang = Locales[Config.Locale] or Locales.en
    local text = lang[key] or Locales.en[key] or key
    if select('#', ...) > 0 then return text:format(...) end
    return text
end
