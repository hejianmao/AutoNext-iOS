import json, os, re, sys
from pathlib import Path

def configure(root, config, values):
    for key, pattern in [('api_id', r'[1-9][0-9]{0,9}'), ('api_hash', r'[a-fA-F0-9]{32}'), ('team_id', r'[A-Z0-9]{10}')]:
        if not re.fullmatch(pattern, str(values.get(key, ''))):
            raise SystemExit('Check ' + key)
    if int(values['api_id']) > 2147483647:
        raise SystemExit('Check api_id')
    source = root / 'Telegram/BUILD'
    text = source.read_text(encoding='utf-8')
    start = text.index('<key>CFBundleURLTypes</key>')
    end = text.index('""".format(', start)
    scheme = 'autonext88342221'
    block = """<key>CFBundleURLTypes</key>
    <array><dict>
        <key>CFBundleTypeRole</key><string>Viewer</string>
        <key>CFBundleURLName</key><string>{telegram_bundle_id}</string>
        <key>CFBundleURLSchemes</key><array><string>%s</string></array>
    </dict></array>
    """ % scheme
    text = (text[:start] + block + text[end:]).replace('<string>Telegram</string>', '<string>AutoNext Test</string>')
    assert '<string>AutoNext Test</string>' in text
    data = json.loads((root/'build-system/template_minimal_development_configuration.json').read_text(encoding='utf-8'))
    data.update({k:str(values[k]) for k in ('api_id','api_hash','team_id')})
    data.update(bundle_id='org.autonext.p88342221.Player', app_specific_url_scheme=scheme)
    with config.open('x') as f:
        json.dump(data, f)
    source.write_text(text, encoding='utf-8')

if __name__ == '__main__':
    os.umask(0o077)
    values = json.loads(Path(sys.argv[2]).read_text(encoding='utf-8')) if len(sys.argv)>2 else {k:os.getenv(k.upper()) for k in ('api_id','api_hash','team_id')}
    configure(Path.cwd(), Path(sys.argv[1]), values)
