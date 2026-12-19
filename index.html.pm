#lang pollen

◊portrait["assets/myface.jpg" "a picture of my face"] I am a PhD student in computer science at ◊link["https://pl.cs.cornell.edu/"]{Cornell University}, advised by ◊link["https://alexandrasilva.org/"]{Alexandra Silva}. I am supported by the ◊link["https://www.nsf.gov/cise/graduate-fellowships"]{NSF CISE Graduate Fellowship}. Previously, I was an MS student at ◊link["https://cs.ucdavis.edu/graduate/graduate-group"]{UC Davis}, advised by ◊link["https://web.cs.ucdavis.edu/~cdstanford/"]{Caleb Stanford}. I worked for a few years on cloud storage at ◊link["https://innovation.ebayinc.com/tech/engineering/"]{eBay} and completed a BS at ◊link["https://cs.uchicago.edu/"]{UChicago}.

I like ◊strong{programming languages}, ◊strong{formal methods}, and their applications to (concurrency ∪ distribution) and (security ∪ privacy). I aim to develop language-oriented tools and abstractions for building ◊em{simple}, ◊em{flexible}, and ◊em{efficient} software, with ◊em{provable guarantees}.

◊section{Research}
My research interests are broadly in the theory, design, and implementation of programming languages, as well as the study of the formal semantics and logics that underpin realistic, foundational software systems. Currently, these interests revolve around two (related) axes.
◊reveal["Languages and formal semantics for agentic security"]{Agentic systems still suffer (and may always suffer) from security and privacy risks, e.g., indirect prompt injection or control-flow hijacking, since they are continuously required to make autonomous decisions based on potentially untrusted data. I am interested in formal, principled, and precise approaches to specifying and enforcing security (and privacy) in agentic systems, drawing upon ideas from language-based security and runtime verification.}
◊reveal["Performance- and resource-aware languages for streaming systems"]{Distributed streaming systems underpin lots of foundational infrastructure, but are hard to get right, both in terms of functional correctness and also in terms of quantitative behavior, such as their performance and resource usage. I am interested in language designs and type systems that enable ◊em{quantitative} and ◊em{temporal} formal reasoning about distributed streaming programs, e.g., about their throughput, latency, and memory consumption, while also providing deeper functional correctness guarantees.}

◊small-section{Service and Activities}
◊em{Student Volunteer} at ◊link["https://popl27.sigplan.org/"]{POPL 2027}
◊em{Artifact Evaluation} for ◊link["https://conf.researchr.org/track/splash-2026/oopsla-2026"]{OOPSLA 2026}
◊em{Summer School} at ◊link["https://www.cs.uoregon.edu/research/summerschool/summer25/"]{OPLSS 2025} and ◊link["https://spli.scot/splv/2025-edinburgh/"]{SPLV 2025}

◊small-section{Miscellaneous}
◊id-table{◊item-description[◊link["files/language-ifc-survey-ecs235b.pdf"]{A Survey of Language-Based Information Flow Control}]{A brief and limited survey containing: a basic introduction to the theory of information flow control; some analysis of attempts to integrate IFC techniques into existing programming languages and language ecosystems; some thoughts on language features that enable such integration, particularly of static, type-based IFC. Final project for ECS235B at UC Davis (Spring 2025).}◊item-description[◊link["files/milner-processes.pdf"]{"Processes: A Mathematical Model of Computing Agents" (Milner 1973)}]{A scan of Robin Milner's paper, which appeared in the Proceedings of the Logic Colloqium (Bristol, July 1973). It contains some early ideas of what would later become CCS and the pi-calculus. I wasn't able to find a copy online anywhere else, so here it is!}}

◊footer{made with robotic indifference -_- (with help from ◊link["https://docs.racket-lang.org/pollen/index.html"]{pollen})
 杜承旸 / ◊|email| / ◊link["https://github.com/lucasdu2"]{GitHub} / ◊link["https://linkedin.com/in/lucaszdu"]{LinkedIn}

◊link["https://www.recurse.com/scout/click?t=ff3a1c13d455733bc31c3dd5ec3d1cf4"]{◊image["assets/rc-icon.png" "Recurse Center logo" "20em"]}}
