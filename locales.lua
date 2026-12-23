Locales = {
    ja = { joined = '%s が入りました', left = '%s が出ていきました', on = '頭の上の名前を出します', off = '頭の上の名前を消しました', help = '頭の上の名前を出す・消す',
        self_on = '自分の名前を出します', self_off = '自分の名前を消しました', self_hidden = '（/names で名前の表示がオフになっています）', self_help = '自分の頭の上の名前を出す・消す', live = '[配信中]', title = '「%s」' },
    en = { joined = '%s joined', left = '%s left', on = 'Name tags on', off = 'Name tags off', help = 'Toggle name tags above players',
        self_on = 'Your own name is on', self_off = 'Your own name is off', self_hidden = ' (name tags are off, use /names)', self_help = 'Toggle the name above your own head', live = '[LIVE]', title = '%s' },
}

function T(key, ...)
    local lang = Locales[Config.Locale] or Locales.en
    local text = lang[key] or Locales.en[key] or key
    if select('#', ...) > 0 then return text:format(...) end
    return text
end
