"""Regenerate the web WOFF2 fonts with FontTools 4.61.1 and Brotli 1.2.0.

Run from the repository root with `python tool/subset_website_fonts.py`.
The originals and Open Font License notices are in assets/fonts.
"""

from pathlib import Path
import unicodedata

from fontTools import subset
from fontTools.ttLib import TTFont


def characters_for_website():
    # Keep Latin, Irish combining marks, punctuation, currency and common symbols
    # for publishing copy. Flutter supplies fallback for other writing systems.
    ranges = ((0x20, 0x024F), (0x0300, 0x036F), (0x1E00, 0x1EFF),
              (0x2000, 0x206F), (0x2070, 0x209F), (0x20A0, 0x20CF),
              (0x2100, 0x214F), (0x2190, 0x21FF), (0x2200, 0x22FF))
    codepoints = {value for start, stop in ranges for value in range(start, stop + 1)}
    for path in [*Path('lib').rglob('*.dart'), *Path('web').glob('*.html'),
                 Path('tool/build_web_metadata.mjs')]:
        codepoints.update(map(ord, unicodedata.normalize('NFC', path.read_text(encoding='utf-8'))))
    return codepoints


def main():
    codepoints = characters_for_website()
    directory = Path('assets/fonts')
    with TTFont(directory / 'Roboto.ttf', recalcTimestamp=False) as font:
        expected = codepoints & font.getBestCmap().keys()
        options = subset.Options()
        options.layout_features = ['*']
        options.name_IDs = ['*']
        subsetter = subset.Subsetter(options=options)
        subsetter.populate(unicodes=codepoints)
        subsetter.subset(font)
        if expected != font.getBestCmap().keys():
            raise ValueError('Roboto lost supported website characters')
        font.flavor = 'woff2'
        font.save(directory / 'Roboto-website.woff2')
    with TTFont(directory / 'Fraunces.ttf', recalcTimestamp=False) as font:
        font.flavor = 'woff2'
        font.save(directory / 'Fraunces.woff2')


if __name__ == '__main__':
    main()
