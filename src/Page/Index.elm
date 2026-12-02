module Page.Index exposing (Model, Msg, Data, page)

import DataSource exposing (DataSource)
import Head
import Head.Seo as Seo
import Page exposing (Page, PageWithState, StaticPayload)
import Pages.PageUrl exposing (PageUrl)
import View exposing (View)
import DataSource.File

import Bootstrap.Grid as Grid

import Html
import Html.Attributes as HtmlAttr
import Pages.Url


import SiteMarkdown
import Shared
import Publications as Pub


type alias Data = List Pub.Publication
type alias RouteParams = {}

type alias Model = ()
type alias Msg = Never

head :
    StaticPayload Data RouteParams
    -> List Head.Tag
head static =
    Seo.summary
        { canonicalUrlOverride = Nothing
        , siteName = "Luis Pedro Coelho's personal website"
        , image =
            { url = Pages.Url.external "https://luispedro.org/files/photos/2019-09-22/LuisPedroCoelho.jpeg"
            , alt = "Luis Pedro Coelho"
            , dimensions = Nothing
            , mimeType = Just "image/jpeg"
            }
        , description = websiteDescription
        , locale = Nothing
        , title = "Luis Pedro Coelho"
        }
        |> Seo.website


websiteDescription : String
websiteDescription = "Luis Pedro Coelho is a computational biologist focusing on the global microbiome. He is the principal investigator of the Big Data Biology Lab at the Centre for Microbiome Research at QUT (Brisbane, Australia)."
page = Page.prerender
        { head = head
        , routes = DataSource.succeed [{}]
        , data = \_ -> Pub.papersLPC
        }
        |> Page.buildNoState { view = view }

view :
    Maybe PageUrl
    -> Shared.Model
    -> StaticPayload Data RouteParams
    -> View Msg
view maybeUrl sharedModel static =
    { title = "Luis Pedro Coelho"
    , body =
        [Grid.simpleRow
            [showPapers static.data
            ]]
    }

intro =
    Html.div
        []
        [SiteMarkdown.mdToHtml """
<img src="/files/photos/2019-09-22/LuisPedroCoelho.jpeg" alt="Luis Pedro Coelho"
    style="float: right; width:36.0%; border-radius: 50%;" />

# Who am I?

I am the principal investigator (PI) of the [Big Data Biology
Lab](https://big-data-biology.org) at the [Centre for Microbiome
Research](https://research.qut.edu.au/cmr/) at the [Queensland University of
Technology](https://www.qut.edu.au/) (Brisbane, Australia) where we study the
global microbiome.

Previously, my lab was hosted at Fudan University in Shanghai (2018–2023).

Before becoming a group leader, I worked at the European Molecular Biology
Laboratory (EMBL) in [Peer Bork's group](https://www.embl.de/~bork/). I have a
PhD from [Carnegie Mellon University](https://www.compbio.cmu.edu/) (2011),
where I worked on [bioimage
informatics](https://en.wikipedia.org/wiki/Bioimage_informatics) for
subcellular location analysis with [Bob
Murphy](https://murphylab.cbd.cmu.edu/).

My [Erdös-Bacon number is 7](/erdos-bacon).

Outside of research, I made [Uncommon Ground](/uncommon-ground), a party game
for teams where each team finds what they secretly have in common and the other
teams pounce if they share it too. You can [play it in your
browser](https://uncommon-ground.xyz/).

[Publication list](/publications)

# Upcoming Travels & Talks

No upcoming events currently scheduled.

[Email me](mailto:luis@luispedro.org) if you want to set up meetings at any of these opportunities (or to invite me for other opportunities). Past and upcoming events are also listed on the [travel page](/travel).

If you want to chat with me about science and such, you can use [my cal.com
link](https://cal.com/luis-pedro-coelho/zoom-15).

# Research Interests

**More technical version:** I am interested in microbiomes. I wish to answer basic questions on what determines the structure of a microbial community in a given environment and what are the differences/similarities between different environments.
Towards this, I pursue both method development (_e.g._ [SemiBin](https://doi.org/10.1038/s41467-022-29843-y) or [NGLess](https://doi.org/10.1186/s40168-019-0684-8)) and [biologically-driven projects](https://doi.org/10.1038/s41586-021-04233-4).
Solving problems related to small proteins (those with fewer than 100 amino acids) is a particular interest of mine.

**Not-so technical version:** Microbes are all around us (including inside of us), what we call a [microbiome](https://en.wikipedia.org/wiki/Microbiome).
With modern technology, it is possible to sequence the DNA of all the microbes in a sample (be it from a soil sample or from a human gut sample).
This allows us to answer questions such as: _what are the microbes present in a given sample? How do they differ between samples? What are the functions of these microbes?_

However, to achieve this, we need to develop computational methods to analyse these data.
My work is focused on both developing these methods and applying them to answer biological questions.

Here is what o3 had to say about my research interests:

> I work at the nexus of microbiology, big data, and machine learning: my group mines massively scaled metagenomic datasets—tens of thousands of environmental and host-associated samples—to build global gene catalogs such as GMGC v1, capturing both canonical proteins and the overlooked “small gene” universe of short open-reading frames. Leveraging these resources, we uncover new biology, most recently assembling AMPSphere, the world’s largest collection of candidate antimicrobial peptides, and experimentally validating their therapeutic promise. In parallel, we create open-source, high-performance tools like SemiBin and SemiBin 2, which use self-supervised neural networks to reconstruct high-quality metagenome-assembled genomes from short- and long-read data with minimal computational cost. Together, these efforts aim to chart the diversity, ecology, and functional capacity of the global microbiome—and translate that knowledge into novel antibiotics and other bioactive molecules.

# Recent Publications

Recent(ish) publications (since 2024; see [full list](/publications)):

"""]

outro =
    Html.div
        []
        [Html.p [] []
        ,SiteMarkdown.mdToHtml """
[All publications\\...](/publications) ([Google Scholar
profile](https://scholar.google.com/citations?user=qTYua0cAAAAJ&hl=en))

# Past News & Travels

## 2026

**Nov 30** Our preprint [Lipidomics Explorer: membrane lipid profiles of cancerous and non-cancerous human cell models to support drug discovery and modelling](https://doi.org/10.64898/2026.11.27.769600) is posted on bioRxiv.

**Nov 28** [Microbiology in Metro South 2026](https://www.trybooking.com/au/event/1665141) in Brisbane, Australia

**Nov 25** Our paper [A long-read metagenomic catalog of near-finished bacterial genomes from Shanghai pet dogs captures gut microbial diversity across geographically distinct cohorts](https://doi.org/10.1186/s13059-026-04360-z) is published in *Genome Biology*.

**Oct 8-11** [Progress Conference 2026](https://rootsofprogress.org/conference/) in Berkeley, CA, USA

**Oct 1** [luish](/software/luish/) 0.3.0 is released. luish is a shell for Linux, written in Rust: it runs scripts as fast as dash, while aiming to be as full-featured as zsh for interactive use.

**Sep 22** [mahotas](/software/mahotas/) 1.4.19 is released, the first release in about two years. It supports Python 3.10–3.14 and NumPy 2.x, builds with meson-python, and fixes several correctness bugs (some change numerical results, see the [ChangeLog](https://github.com/luispedro/mahotas/blob/main/ChangeLog)).

**Aug 26** [AusBiotech QLD BioBriefing: AI and Quantum Technologies in Biotech Discovery and Translation](https://www.ausbiotech.org/ABT/iCore/Events/Event_display.aspx?EventKey=2608QLDBB) in Brisbane, Australia

**Aug 16-21** [20th International Symposium on Microbial Ecology (ISME20)](https://isme-microbes.org/events/isme20-in-auckland/) in Auckland, New Zealand

**Aug 4** Our paper [Milk osteopontin alters the infant microbiome to drive DC hematopoiesis and disease tolerance](https://doi.org/10.1016/j.cell.2026.07.022) is published in *Cell*.

**Aug 2-7** [Environmental Dimensions of Antimicrobial Resistance (EDAR8)](https://www.crcsaafe.com.au/environmental-dimensions-of-amr-conference) in Brisbane, Australia

**Aug 1** Our paper [Micropollutants and the Restructuring of Microbial Resilience in the Anthropocene](https://doi.org/10.1111/gcb.71073) is published in *Global Change Biology*.

**May 18** Talk at the [55th Annual Meeting of SBBq](https://www.sbbq.org.br/) in Águas de Lindóia, SP, Brazil. "Big data and small genes. The small proteins of the global microbiome"

**May 12** Our preprint [The elusive resistome: a global comparison reveals large discrepancies among detection pipelines](https://doi.org/10.64898/2026.05.11.724158) is posted on bioRxiv.

**Apr 3** Our paper [Unbinned contigs expand known diversity in the global microbiome](https://doi.org/10.1038/s41564-026-02314-6) is published in *Nature Microbiology*.

**Apr 1** Our paper [Storage and soil depth, in addition to wastewater treatment, govern microbiota, and mobile genetic element and antibiotic resistance markers during reclaimed water irrigation](https://doi.org/10.1016/j.watres.2026.125889) is published in *Water Research*.

**Mar 21** Our preprint [Long-read metagenomic sequencing reveals novel lineages and functional diversity in urban soil microbiome](https://doi.org/10.64898/2026.03.20.713087) is posted on bioRxiv.

**Mar 5** Our paper [A gut microbiome-kidney-heart axis predictive of future cardiovascular diseases](https://doi.org/10.1038/s41467-026-69405-0) is published in *Nature Communications*.

**Mar 1** Our paper [Persistence of high-risk antimicrobial resistance genes in extracellular DNA along an urban wastewater-river continuum](https://doi.org/10.1016/j.celrep.2026.117128) is published in *Cell Reports*.

**Feb 25** Talk at [BRISJAMS](https://jams.org.au/index.php/jams-brisbane/) in Brisbane, Australia. "AI and big data in microbiology: the hype, the promise, and the disappointments"

## 2025

**Dec 15-18** Keynote at the [19th International Conference on Data and Text Mining in Biomedical Informatics (DTMBIO 2025)](https://dtmbio.net/) in Muju, Republic of Korea.

**Nov 20** Our paper [proGenomes4: providing 2 million accurately and consistently annotated high-quality prokaryotic genomes](https://doi.org/10.1093/nar/gkaf1208) is published in *Nucleic Acids Research*.

**Oct 23-24** I attended the [Queensland Immunology Networking Symposium](https://www.qirc.com.au/qins25)

**Oct 13-15** I was in Houston for the [SMBE Satellite Meeting: Evolutionary Biochemistry of Insect Antimicrobial Peptides](https://uh.edu/nsm/biology-biochemistry/news-events/smbe-meeting/).

**Sep 17** Our preprint [Capturing global pet dog gut microbial diversity and hundreds of near-finished bacterial genomes by using long-read metagenomics in a Shanghai cohort](https://doi.org/10.1101/2025.09.17.676595) is posted on bioRxiv.

**Sep 16-19** I was at the [EMBL Human Microbiome Symposium](https://www.embl.org/about/info/course-and-conference-office/events/ees25-08/).

**Aug 17-22, 2025** [Decoding Microproteins Across Evolution and Disease GRC](https://www.grc.org/decoding-microproteins-across-evolution-and-disease-conference/2025/) in Barcelona, Spain

**Aug 1** Our preprint [AEMB: a computationally efficient abundance estimation method for metagenomic binning](https://doi.org/10.1101/2025.07.30.667338) is posted on bioRxiv.

**Jul 15-24** I was in London and then in Liverpool for the [ISMB/ECCB 2025 – Intelligent Systems for Molecular Biology & European Conference on Computational Biology](https://www.iscb.org/ismbeccb2025)

**Jun 3** Our review [AI-Driven Antimicrobial Peptide Discovery: Mining and Generation](https://doi.org/10.1021/acs.accounts.0c00594) is published in *Accounts of Chemical Research*.

**Apr 15-18** I was at the [Pakistan Society for Microbiology Conference](https://qau.edu.pk/events/15th-biennial-conference-organized-by-the-pakistan-society-for-microbiology/).

**Apr 15** [argNorm published at Bioinformatics](https://doi.org/10.1093/bioinformatics/btaf173)

## 2024

**Dec 10 & 12**: _Open office hours_. Two sessions at different times of the day, so it works for all timezones. Attendance is free, but registration is required:
- Dec 10 @ 9.30am UTC ([find your local time](https://everytimezone.com/s/af68ee61)): [Register now](https://qut.zoom.us/meeting/register/tZYpduitqjwtGdZydsw8CieA_UNn_5oDeaLB)
- Dec 12 @ 9.30pm UTC ([find your local time](https://everytimezone.com/s/d4dac6a1)): [Register now](https://qut.zoom.us/meeting/register/tZwof-mrpzMvHNe7ljcCtSidpzoxkZMGjO2E)

**Nov 11-15** I co-taught a 1 week course on state-of-the-art bioinformatic approaches to analyze metagenomic data. Click [here](https://www.physalia-courses.org/courses-workshops/environmental-metagenomics/) to learn more and register.

**Nov  3-6** I will be in Sydney. On the 4th, I will present at the [Symposium on Bioinformatics Excellence and Innovation](https://www.abacbs.org/conference2024/home) which is part of the ABACBS conference.

**Oct 14-24** I will be in Shanghai

**Oct 15** Our paper [Quest for Orthologs in the Era of Biodiversity Genomics](https://doi.org/10.1093/gbe/evae224) is published in *Genome Biology and Evolution*.

**Sep 24** I will be presenting online at [APBioNet](https://www.apbionet.org/news/finding-antimicrobial-peptides-in-the-global-microbiome-using-machine-learning/) on using machine learning to find antimicrobial peptides in the global microbiome. The talk will be on September 24, 2024 at 5am UTC (1pm SGT). [Learn more and register](https://apbtalks.apbionet.org/event/finding-antimicrobial-peptides-in-the-global-microbiome-using-machine-learning/)

**Aug 31** Our paper [A catalog of small proteins from the global microbiome](https://doi.org/10.1038/s41467-024-51894-6) is published in *Nature Communications*.

**Aug 18-23** I was in Cape Town, South Africa for [ISME19](https://isme19.isme-microbes.org/). I will present at the [Night of the Microbes event](https://www.sun.ac.za/english/Lists/Events/DispForm.aspx?ID=5882&RootFolder=%2Fenglish%2FLists%2FEvents&Source=http%3A%2F%2Fwww%2Esun%2Eac%2Eza%2Fenglish%2FPages%2Fdefault%2Easpx%3Ftid%3D23).

**July 19-22**: I was in San Francisco

**July 12-17**: [ISMB2024, followed by the Quest for Orthologs meeting](https://www.iscb.org/ismb2024/) in Montreal, Canada. I presented a talk on [AMPSphere](https://doi.org/10.1016/j.cell.2024.05.013) and on [long term sustainable research software](https://journals.plos.org/ploscompbiol/article?id=10.1371/journal.pcbi.1011920) ([YouTube version](https://youtu.be/yCgvvVQJE9I)).

**July 4**: [ASM (the Australian one)](https://asmicro-2024.p.asnevents.com.au/days/2024-07-04), in Brisbane, QLD, Australia

**Jun 11** The [AMPSphere manuscript](https://doi.org/10.1016/j.cell.2024.05.013) was featured in several news outlets, including the BBC ([*Science in Action*](https://www.bbc.co.uk/sounds/play/w3ct5vct)), [*Deutsche Welle*](https://www.dw.com/en/are-scientists-finally-beating-antimicrobial-resistance/a-69275675), [*Guardian*](https://www.theguardian.com/society/article/2024/jun/05/ai-antibiotic-resistance), [*El País*](https://elpais.com/ciencia/2024-06-05/desvelado-el-mayor-catalogo-de-nuevas-moleculas-antibioticas-casi-un-millon-de-compuestos-desconocidos.html), [*Folha de São Paulo*](https://www1.folha.uol.com.br/equilibrioesaude/2024/06/estudo-identifica-quase-1-milhao-de-substancias-potenciais-contra-bacterias-resistentes.shtml) as well as mentions as a [Nature Research Highlight](https://www.nature.com/articles/d41586-024-01654-9) and in the [Science Adviser](https://www.science.org/content/article/scienceadviser-kicking-trump-twitter-helped-reduce-fake-news).

**Jun 5** AMPSphere manuscript [published in Cell](https://doi.org/10.1016/j.cell.2024.05.013)

**May 14** New Season of *Extremely Open Science*. See [episode 1](https://youtu.be/N-O3n63-fcY?si=LgNx5cabFEots3jA) and the [sardyne github repository](https://github.com/BigDataBiology/sardyne)

**May 9** [open office hours](/office-hours) (Zoom)

**Apr 27** [argNorm](https://github.com/BigDataBiology/argNorm) v0.3.0 has been released

**Apr 24** [open office hours](/office-hours) (Zoom)

**Mar 8** Our review [Challenges in computational discovery of bioactive peptides in ’omics data](https://doi.org/10.1002/pmic.202300105) is published in *PROTEOMICS*.

**Mar 5** Our paper [A global survey of prokaryotic genomes reveals the eco-evolutionary pressures driving horizontal gene transfer](https://doi.org/10.1038/s41559-024-02357-0) is published in *Nature Ecology & Evolution*.

**Feb 12** Our preprint [Ubiquity of inverted ’gelatinous’ ecosystem pyramids in the global ocean](https://doi.org/10.1101/2024.02.09.579612) is posted on bioRxiv.

**Jan 23-25** Berlin, Germany

## 2023

**Dec 18** Our paper [Functional and evolutionary significance of unknown genes from uncultivated taxa](https://doi.org/10.1038/s41586-023-06955-z) is published in *Nature*.

**Nov 12-15**: [The 22nd International Conference on Bioinformatics (InCoB 2023)](https://incob.apbionet.org/incob23/) in Brisbane. I presented a highlight talk on [SemiBin](https://doi.org/10.1038/s41467-022-29843-y) (including [SemiBin2](https://academic.oup.com/bioinformatics/article/39/Supplement_1/i21/7210480)).

**Oct 28** Our paper [SPIRE: a Searchable, Planetary-scale mIcrobiome REsource](https://doi.org/10.1093/nar/gkad943) is published in *Nucleic Acids Research*.

**Oct 15-20**: [International Peptide Symposium 2023](https://www.peptides2023.org/) in Brisbane. I presented the talk _A survey of antimicrobial peptides from the global microbiome_.

**Sep 20** Our paper [Evidence of a causal and modifiable relationship between kidney function and circulating trimethylamine N-oxide](https://doi.org/10.1038/s41467-023-39824-4) is published in *Nature Communications*.

**Aug 21-24**: [Quadram Institute](https://quadram.ac.uk/) in Norwich (UK).

**July 27**: I was awarded an [ARC Future Fellowship](https://rms.arc.gov.au/RMS/Report/Download/Report/a3f6be6e-33f7-4fb5-98a6-7526aaa184cf/249) to work on small proteins of the global microbiome at QUT.

**July 23-27**: [ISMB](https://www.iscb.org/ismbeccb2023) (Lyon, France) - [talk](https://2023-07-25-talk-semibin.big-data-biology.org)

**Jul 1** Our paper [Towards Monitoring of Antimicrobial Resistance in the Environment: For what Reasons, How to Implement It, and What Are the Data Needs?](https://doi.org/10.1016/j.envint.2023.108089) is published in *Environment International*.

**Jun 30** Our paper [SemiBin2: self-supervised contrastive learning leads to better MAGs for short- and long-read sequencing](https://doi.org/10.1093/bioinformatics/btad209) is published in *Bioinformatics*.

**June 15-18**: [Vibecamp](https://vibe.camp/)

**May 31-June 2**: [microProteins 2023](https://plen.ku.dk/english/calendar/2022/microproteins-2023-unraveling-the-universe-of-microproteins---from-discovery-to-physiology-and-application/) (Copenhagen, Denmark)

**May 19** Our paper [ResFinderFG v2.0: a database of antibiotic resistance genes obtained by functional metagenomics](https://doi.org/10.1093/nar/gkad384) is published in *Nucleic Acids Research*.

**April 2-6**: Paris (France) for EMBARK and visiting INRAE

**Jan 9-13**: At the University of Warwick

[older news items ...](/news)
"""]

isRecent : Pub.Publication -> Bool
isRecent pub = pub.year >= 2024

showPapers : List Pub.Publication -> Grid.Column Msg
showPapers papers =
    let
        recentPapers = List.filter isRecent papers
    in Grid.col []
        [intro
        , Html.div
            []
            (List.indexedMap (showPaper (List.length recentPapers)) recentPapers)
        ,outro
        ]

showPaper n ix p =
        Html.p [HtmlAttr.style "margin-top" "0em"
               ,HtmlAttr.style "margin-bottom" "0em"]
            [Html.i [] [Html.text (String.fromInt (n-ix) ++ ". ")]
            ,Html.a
                [HtmlAttr.href ("https://doi.org/"++p.doi)]
                [Html.cite [] [Html.text p.title]]
            ,Html.text " by "
            ,Html.span []
                (Pub.showAuthors False p.authors)
            ,Html.text " in "
            ,Html.span [HtmlAttr.style "font-variant" "small-caps"] [Html.text p.journal]
            ,Html.text (" ("++String.fromInt p.year++").")
            ]

