# Copyright 2026 Paul Maddern (paul@arcadegeek.co.uk)
"""HtmlWriter for Flunky: title-case section headers on the game index."""

from skoolkit.skoolhtml import HtmlWriter, T_LAYOUT


class FlunkyHtmlWriter(HtmlWriter):
    def format_template(self, name, fields):
        if name == T_LAYOUT and self._get_page_id() == 'GameIndex':
            for section in fields['sections']:
                if section['header'] == 'Other code':
                    section['header'] = 'Other Code'
        return HtmlWriter.format_template(self, name, fields)
