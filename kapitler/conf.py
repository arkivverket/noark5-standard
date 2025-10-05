# Configuration file for the Sphinx documentation builder.
#
# For the full list of built-in configuration values, see the documentation:
# https://www.sphinx-doc.org/en/master/usage/configuration.html

# -- Project information -----------------------------------------------------
# https://www.sphinx-doc.org/en/master/usage/configuration.html#project-information

project = 'Noark 5'
copyright = 'Denne spesifikasjonen faller inn under unntakene i ' \
            'åndsverksloven § 14 og er ikke opphavsrettslig vernet.'
author = 'Arkivverket'

version = 'versjon 6'
release = 'versjon 6'

html_title = f"{project} {release}"

# -- General configuration ---------------------------------------------------
# https://www.sphinx-doc.org/en/master/usage/configuration.html#general-configuration

extensions = [
    #"myst_parser"
]
#source_suffix = {'.md': 'markdown'}

templates_path = ['_templates']
exclude_patterns = []

language = 'nb_NO'

# -- Options for HTML output -------------------------------------------------
# https://www.sphinx-doc.org/en/master/usage/configuration.html#options-for-html-output

html_theme = 'furo'
html_static_path = ['_static']
