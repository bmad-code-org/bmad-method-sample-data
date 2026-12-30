# Companies and people

[Open the interactive directory](index.html) or share the HTML file by itself. Download it and open it in a browser for interactive charts. All 46 profiles and the company details are available offline, including a reading view when scripts are disabled. The optional GitHub links open the repository and its other sample collections.

Use these fictional people for BMad Method demonstrations, training and evaluations. Their different jobs, skills and working environments make it possible to compare how BMad helps individuals and teams without using real customer or employee data.

| Group | Profiles | Focus |
| --- | ---: | --- |
| [FieldGrid Federal Systems](fieldgrid/README.md) | 29 | A defense contractor working on military simulation, applied research, field services and modernization. Meet 24 employees and five external contacts. |
| [Spine & Span](spine-and-span/README.md) | 5 | A small startup building AI agents for independent retailers. All five people wear several hats. |
| [Juniper Books](juniper-books/README.md) | 3 | An independent bookstore with an owner and two part-time booksellers who work across the shop and online store. |
| [Solopreneurs](solopreneurs/README.md) | 4 | Four separate businesses in software support, live events, developer tools and bicycle repair. |
| [Hobbyists](hobbyists/README.md) | 5 | Independent builders with interests in photography, electronics, storytelling, science and open-source AI tools. |

## Using a profile

Choose a setting and a person. Read what they know, what they can decide and how familiar they are with BMad. Their goal, pace and need for guidance can change with the work. Keep their identity when they change direction or a hobby becomes a business.

## Maintaining the directory

The [BMad Method sample data repository](https://github.com/bmad-code-org/bmad-method-sample-data) is the source of truth. The BMad Enterprise artifact and downloaded copies are snapshots. Make changes in the repository first.

1. Edit the relevant Markdown under `companies/`. Organizations keep their reporting lines in their README and individual profiles in `personas/`. Independent profiles live directly in their collection folder.
2. For roster changes, update the counts and links here, the group's README and the matching chart in [index.html](index.html). Each entry in `data-ids` is a profile filename without its extension. Maintain the layout, navigation and links to other collections in the HTML. The refresh script builds the directory list and reading view from Markdown.
3. From the repository root, run `python3 companies/refresh.py` with Python 3.9 or later. Use `python3 companies/refresh.py --check` to check for drift without writing. Open the HTML locally and check the affected profiles.
4. Include the Markdown, any generator changes and `companies/index.html` together in the same pull request. After it merges, replace the BMad Enterprise artifact with the exact HTML from `main`. Compare the edition shown in the footer to confirm both copies match.
