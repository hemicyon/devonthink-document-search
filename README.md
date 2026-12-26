# DEVONthink Search Alfred Workflow

## Installation

[Download the workflow](https://github.com/hemicyon/devonthink-document-search/releases/latest) and open to install in Alfred.

## Features

Search your DEVONthink documents with Alfred. 

![](./images/dt-options.png)

## Initial Setup

Before first use, run the `dtr` command to refresh the list of databases. Use `dtr` to refresh the database list after adding or removing any other databases in DEVONthink. Note: only open databases are discoverable. 

![](./images/dt-db-refresh.png)

## Usage

Use `dt [your search string]` to search all available databases. 

![](./images/dt-search.png)

- <kbd>↩</kbd> to open the record in a new window
- <kbd>⌘</kbd><kbd>↩</kbd> to open the record in a new tab
- <kbd>⌥</kbd><kbd>↩</kbd> to narrow search to a specific database

Use `dtb [your search string]` to select a database to search.

![](./images/dt-db-select.png)

- <kbd>↩</kbd> to search the selected database
- <kbd>⌥</kbd><kbd>↩</kbd> to open the selected database in DEVONthink

![](./images/dt-db-search.png)

## Compatibility

Confirmed compatibility with Alfred 6, Alfred 5, and DEVONthink 3

## Note

This workflow relies on DEVONthink's native Applescript search engine, which means DEVONthink must be open and running in order to execute searches with Alfred.

## Credits

Fork of [Marko Kaestner](https://github.com/markokaestner)'s [DEVONthink Document Search Alfred 2 Workflow](https://github.com/markokaestner/devonthink-document-search) ([presumed abandoned](https://github.com/markokaestner/devonthink-document-search/issues/3))
