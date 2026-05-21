#!/usr/bin/env python3
"""Replace module article content with real topic-related articles."""

import sqlite3
import re
import os

DB = 'assets/database/vocab_reader.db'

conn = sqlite3.connect(DB)
cur = conn.cursor()


def get_words(mod):
    cur.execute(
        'SELECT id, word FROM word_table WHERE scope_type="module" AND scope_id=?',
        (mod,))
    return {row[1]: row[0] for row in cur.fetchall()}


def update_article(aid, title, content):
    wc = len(content.split())
    cur.execute(
        'UPDATE article_table SET content=?, estimated_words=? WHERE id=?',
        (content, wc, aid))
    cur.execute('DELETE FROM article_word_table WHERE article_id=?', (aid,))
    return wc


def extract_sentences(text):
    return [s.strip() for s in re.split(r'(?<=[.!?])\s+', text) if s.strip()]


def link_words(aid, content, word_list, word_to_id):
    sentences = extract_sentences(content)
    order = 0
    already_linked = set()
    for s in sentences:
        for word in word_list:
            wid = word_to_id.get(word)
            if wid is None or wid in already_linked:
                continue
            if re.search(r'\b' + re.escape(word) + r'\b', s, re.IGNORECASE):
                cur.execute(
                    'INSERT INTO article_word_table (article_id, word_id, order_in_article, sentence_context) VALUES (?,?,?,?)',
                    (aid, wid, order, s))
                already_linked.add(wid)
                order += 1


# ============================================================
# BIO - Biology (218 words, 12 articles)
# ============================================================
print("=== BIO module ===")
bio_words = get_words('bio')

bio_articles = {
    "bio_article_01":
    "The realm of modern biology encompasses an extraordinary range of scientific inquiry. "
    "When we consider the nature of illness, we must recognize that both personal genetics and "
    "environmental factors play crucial roles. The ministry of health in many countries funds "
    "research into the physics of living systems, examining how atoms and molecules interact "
    "within cells. Charitable organizations and generous donors have supported countless studies "
    "on mental health, providing the apparatus needed for cutting-edge research. The appropriate "
    "dose of medicine can mean the difference between recovery and prolonged suffering. A simple "
    "cough may indicate a more serious condition, and scientific methods have helped us understand "
    "the mechanisms of cancer. Despite these challenges, many patients thrive under proper medical "
    "care. The chemistry of life, from medical treatments to the body's ability to heal itself, "
    "continues to amaze researchers worldwide.",

    "bio_article_02":
    "The welfare of populations depends heavily on advances in biological navigation through "
    "complex healthcare systems. Abstract concepts in biology often become concrete through careful "
    "observation and experimentation. The gracious work of medical professionals around the world "
    "ensures that exercise and preventive care reach those in need. A domestic approach to healthcare, "
    "combined with international cooperation, has led to better outcomes. Biology teachers emphasize "
    "that genes determine many traits, and that gene therapy offers hope for previously untreatable "
    "conditions. The stomach and digestive system represent a frontier of ongoing research. "
    "In a typical biology laboratory, researchers spray slides with special stains to visualize "
    "cellular structures. The humble tube, whether a test tube or a feeding tube, remains an "
    "indispensable tool in biological research and medical treatment.",

    "bio_article_03":
    "The poetry of nature inspires biologists to study the intricate patterns of life. "
    "A scholar of biology must understand agriculture as the foundation of human civilization. "
    "The phenomenon of seasonal change affects all living organisms, from the plants that synthesize "
    "vitamins to the animals that consume them. Butterflies, with their delicate constitution, serve "
    "as important indicators of environmental health. When disturbed, some organisms emit a peculiar "
    "odor as a defense mechanism. The priest in ancient societies often served as the primary "
    "healthcare provider, combining spiritual and herbal remedies. This custom of combining traditional "
    "and modern medicine persists in many cultures today. Biological research has helped us understand "
    "chemical compounds at the molecular level.",

    "bio_article_04":
    "When animals become ill, veterinarians must first examine them in a clinical setting. "
    "The hospital environment requires strict protocols to prevent the spread of infection. "
    "Every rule has an exception, but in medicine, standard procedures exist for good reason. "
    "Understanding crime from a biological perspective involves examining brain chemistry and "
    "genetic predispositions. A high fever is the body's natural defense against infection, "
    "signaling that the immune system is fighting pathogens. The clinic serves as the front line "
    "of healthcare delivery in most communities. Biological research has shown that exposure to "
    "nature can speed recovery and reduce the need for medication.",

    "bio_article_05":
    "Recent discoveries in biology are notable for their positive impact on human health. "
    "The clinic of tomorrow will integrate genetic screening into routine checkups. "
    "The nucleus of a cell contains the genetic blueprint of an organism. "
    "A prescription for antibiotics must be completed fully, even when symptoms improve. "
    "The cell membrane acts as a selective barrier, controlling which substances enter and exit. "
    "In the hospital pharmacy, medications are stored under carefully controlled conditions. "
    "A solid foundation in biology is essential for understanding modern medicine. "
    "Physicians must carefully examine patients and consider multiple factors before reaching a diagnosis.",

    "bio_article_06":
    "The future of humanity depends on our understanding of biological systems. "
    "Hardy organisms that survive in extreme environments teach us about the limits of life. "
    "The process of fission, whether in bacteria or mitochondria, is fundamental to reproduction "
    "and energy production. Abstract models in biology help us predict population dynamics and "
    "ecosystem changes. The horizon of biological knowledge expands with each new discovery. "
    "Biologists often investigate how organisms adapt to their surroundings. "
    "Understanding the mechanism of photosynthesis has enabled advances in renewable energy research. "
    "The period of gestation varies dramatically across different species, from days to years.",

    "bio_article_07":
    "Humanitarian efforts in global health rely on biological research to combat disease. "
    "In the hospital ward, nurses monitor patients for signs of improvement or deterioration. "
    "An outbreak of infectious disease requires rapid response from public health authorities. "
    "The constitution of an organism determines how it responds to environmental stress. "
    "Efforts to revive damaged ecosystems demonstrate the resilience of nature. "
    "The extinction of species represents an irreversible loss of biological diversity. "
    "In a crisis, healthcare workers must be calm, efficient, and well-trained. "
    "Modern biology has equipped us with tools to accelerate the recovery of threatened species.",

    "bio_article_08":
    "Technology has revolutionized the field of biology, enabling research at unprecedented scales. "
    "An epidemic requires coordinated international response and robust healthcare infrastructure. "
    "The poetry of biological systems lies in their elegant complexity and efficiency. "
    "Current research in biology focuses on understanding the microbiome and its impact on health. "
    "A scholar of biology must be willing to question established theories and explore new ideas. "
    "The outer layer of skin serves as the body's first defense against pathogens. "
    "Evolutionary biology helps us understand how species have adapted to their environments over time. "
    "Biological clocks regulate the daily rhythms of virtually all living organisms.",

    "bio_article_09":
    "The incidence of certain diseases varies significantly across different populations. "
    "Revolutionary techniques in gene editing have opened new possibilities for treating genetic disorders. "
    "The noble pursuit of scientific knowledge drives biologists to explore the unknown. "
    "Modern surgery has been transformed by our understanding of human anatomy and infection control. "
    "An increasing number of people are choosing to adopt healthier lifestyles based on biological research. "
    "The advance of medical science has dramatically improved life expectancy worldwide. "
    "Understanding the decay of organic matter is essential for fields from agriculture to forensic science.",

    "bio_article_10":
    "With few exceptions, all living organisms are composed of cells that share common features. "
    "Scientists collaborate across disciplines to tackle complex biological problems. "
    "Diet plays a crucial role in health, influencing everything from heart function to brain performance. "
    "Solidarity among researchers has accelerated progress in understanding and treating diseases. "
    "The gene is the fundamental unit of heredity, encoding the instructions for building and maintaining "
    "an organism. International research teams share data and resources freely. "
    "A biologist must be generous with their time and knowledge when mentoring the next generation "
    "of scientists. The relationship between structure and function is a central theme in biology.",

    "bio_article_11":
    "Crude oil spills have devastating effects on marine ecosystems and the organisms that inhabit them. "
    "A diet rich in vegetables provides essential nutrients for human health. "
    "The vegetation of tropical rainforests represents an immense reservoir of biodiversity. "
    "A tablet of medication must be taken according to the prescribed schedule for maximum effectiveness. "
    "The realm of microbiology explores the invisible world of bacteria, viruses, and other microorganisms. "
    "There is a grain of truth in the saying that nature is the best physician. "
    "The cells that line our digestive tract are renewed every few days. "
    "A barrel of seawater contains millions of microorganisms that form a complex ecosystem.",

    "bio_article_12":
    "Pathogens that infect humans have evolved sophisticated mechanisms to evade the immune system. "
    "The concept of cloning has raised both excitement and concern in the biological community. "
    "A persistent cough may indicate an underlying respiratory infection. "
    "The welfare of laboratory animals is an important ethical consideration in biological research. "
    "The mosquito is responsible for transmitting more human diseases than any other insect. "
    "A thorough investigation of disease outbreaks requires collaboration between biologists "
    "and public health officials. An organism's ability to survive depends on its adaptations "
    "to the surrounding environment.",
}

for aid, content in bio_articles.items():
    day = aid.replace('bio_article_', '')
    title = f'生物科学 - Day {day}'
    wc = update_article(aid, title, content)
    link_words(aid, content, list(bio_words.keys()), bio_words)
    cur.execute('SELECT COUNT(*) FROM article_word_table WHERE article_id=?', (aid,))
    linked = cur.fetchone()[0]
    total_words = len(bio_words)
    print(f'  {aid}: {wc} article words, {linked}/{total_words} vocab words linked')

conn.commit()
print("BIO done!")

# ============================================================
# CS - Computer Science (615 words, 12 articles)
# ============================================================
print("\n=== CS module ===")
cs_words = get_words('cs')

cs_articles = {
    "cs_article_01":
    "The scale of modern computing is difficult to comprehend. The lift in performance from early "
    "computers to today's machines represents an extraordinary achievement. A lever in mechanical "
    "terms finds its digital equivalent in the principle of leverage applied to data processing. "
    "Direct manipulation of data through user interfaces has transformed how we interact with "
    "information. Online advertisement platforms use sophisticated algorithms to target users. "
    "It is advisable for companies to invest in cybersecurity measures. Adequate funding is "
    "essential for research in emerging technologies. The advent of cloud computing has changed "
    "the economics of information technology. An agent in artificial intelligence is designed to "
    "perceive its environment and take actions. Aggressive optimization can improve program "
    "performance. An alternative approach uses functional programming over object-oriented design. "
    "The annual technology conference brings together innovators worldwide. The application of "
    "machine learning to real-world problems has accelerated dramatically. Software architecture "
    "refers to the fundamental structure of a system. An array is one of the most fundamental "
    "data structures. Artificial intelligence has made remarkable progress. The assembly of "
    "complex systems requires careful coordination. Assessment of code quality is important. "
    "An assumption in algorithm design must be explicitly stated. Automation of routine tasks "
    "has been a primary goal since computing's inception. Available bandwidth determines data "
    "transmission speed. Basic research often leads to practical applications. The basis of "
    "all modern computing is the binary number system. The behavior of concurrent programs "
    "can be difficult to analyze. A bit is the most basic unit of information. Boolean logic "
    "is the foundation of all digital computation. Breadth-first search is essential for "
    "traversing graphs. The breakdown of complex systems into components is a core practice. "
    "A breakthrough in quantum computing could transform the landscape. The breadth of "
    "computer science encompasses theory and applications. Broadband internet access has "
    "become essential infrastructure. A bug in the code can have far-reaching consequences.",

    "cs_article_02":
    "Developers must ask the right questions before designing a system. The manufacture of "
    "chips requires extremely precise engineering processes. Technical skills alone are not "
    "sufficient for success. The interaction between hardware and software is mediated by "
    "the operating system. The development of programming languages continues to address "
    "emerging needs. A cable connects peripheral devices to the system. Calculation of "
    "complex algorithms requires significant power. A calendar application must handle "
    "time zones correctly. The camera on modern smartphones is a sophisticated device. "
    "Capacity planning ensures systems handle expected demand. A career in computer science "
    "offers diverse opportunities. The case for investing in cybersecurity has never been "
    "stronger. Central processing units have evolved dramatically. A certificate in cloud "
    "computing can enhance career prospects. Change is inevitable in software development. "
    "The channel through which data flows must be secure. The character encoding standard "
    "represents text in computers. A chip is the heart of every computing device. The choice "
    "of programming language can significantly impact success. A class is the fundamental "
    "building block of object-oriented programming. Clean code is easier to maintain. "
    "The client-server architecture remains a dominant model. The cloud has transformed "
    "how organizations deploy applications. A cluster of computers can solve complex problems. "
    "The codebase of a mature project contains accumulated knowledge. Collaboration tools "
    "are essential for distributed teams.",

    "cs_article_03":
    "Reform in software engineering practices has led to more reliable systems. The typewriter "
    "was an early precursor to the modern keyboard. In accordance with industry standards, "
    "code must be properly documented. A component in software architecture should have a "
    "single responsibility. The motion of data through networks follows specific protocols. "
    "A command-line interface provides direct control over the system. A committee of engineers "
    "reviews proposed architectural changes. Communication protocols define how systems exchange "
    "data. A company's digital infrastructure requires ongoing investment. Comparison of "
    "different algorithms helps developers choose the right approach. Software must be compatible "
    "with various operating systems and platforms. A compiler translates high-level code into "
    "machine instructions. Complexity is the enemy of reliable software. A component-based "
    "architecture promotes code reuse. A computer is only as powerful as its software allows. "
    "Concentration of computing resources in data centers has enabled cloud services. "

    "A concept in computer science must be precisely defined before implementation. "
    "Concrete examples help programmers understand abstract ideas. Conditions in if-statements "
    "control program flow. Configuration management ensures consistent deployments. "
    "Connection between systems requires standardized interfaces. Consciousness of "
    "security implications is crucial for developers. A console provides text-based "
    "interaction with the system. A constant in programming represents an unchanging value. "
    "Constraints in optimization problems define valid solutions. Construction of reliable "
    "software requires disciplined practices. A consultant brings specialized expertise to projects. "
    "Consumer technology has driven innovation in user interfaces. Contact between developers "
    "and stakeholders ensures requirements are met. A container encapsulates an application "
    "and its dependencies. Content management systems power modern websites. Context is "
    "crucial for understanding program behavior. A contract defines the interface between "
    "software components. Control flow determines the order of execution. The controller "
    "in MVC architecture handles user input.",

    "cs_article_04":
    "A project in software development requires careful planning and execution. A liter of "
    "coolant keeps high-performance servers at optimal temperature. The punched card was an "
    "early data storage medium. Hardware components must be compatible with the system "
    "architecture. A microcomputer contains all components of a computer on a single chip. "
    "A converter translates data from one format to another. Cooperation between development "
    "and operations teams enables DevOps practices. A copy of data should be kept as backup. "
    "The core of an operating system manages hardware resources. Corporate IT departments "
    "must balance innovation with security. Correctness of algorithms must be mathematically "
    "proven. The cost of computing has decreased dramatically over decades. A council of "
    "architects reviews major technical decisions. A counter tracks iterations in program loops. "
    "A course in data structures is fundamental to computer science education. The course of "
    "technology development follows predictable patterns. A court may need to interpret "
    "software patent claims. The cover of a server protects internal components. A crack in "
    "system security can lead to data breaches. The craft of programming requires both "
    "skill and creativity. Creative problem-solving is essential for software engineers. "
    "Credit for open-source contributions builds professional reputation. A crisis in "
    "cybersecurity requires immediate response. Critical systems must have redundancy built in. "

    "A crop of new programming languages appears each year. The crown of software engineering "
    "is building systems that users love. A crude prototype helps validate ideas quickly. "
    "Current technology trends favor cloud-native architectures. The curtain of complexity "
    "is lifted by good abstractions. A cushion of resources prevents system failure under load. "
    "Custom software development addresses specific business needs. A cycle in a graph can "
    "indicate infinite loops. A cylinder of a hard drive stores data on spinning platters. "
    "The damage from a data breach can be extensive. A dam of technical debt impedes progress. "
    "Data is the raw material for machine learning. A database organizes information for "
    "efficient retrieval. Daylight between specifications and implementation causes defects. "
    "A deadline creates pressure that can affect code quality. The dealer of cloud services "
    "must ensure reliability and performance. A debate about programming paradigms continues "
    "in academic circles. Debugging is twice as hard as writing code. A decade of experience "
    "is valuable but not sufficient. A decision in architecture affects the entire system. "
    "A declaration in programming introduces a new identifier. A decrease in response time "
    "improves user experience. A defect in production must be addressed immediately. "
    "The defense of systems against attacks requires constant vigilance. A definition of "
    "requirements is the first step in development.",

    "cs_article_05":
    "A poll of developers reveals diverse technology preferences. Publicity around security "
    "breaches damages user trust. The breakdown of a monolith into microservices improves "
    "scalability. The screen is the primary interface between users and computers. A rumour "
    "about a new technology can influence market trends. A dictionary of programming terms "
    "helps newcomers learn. The difference between syntax and semantics is fundamental. "
    "Digital transformation has reshaped entire industries. A dilemma in system design "
    "requires balancing trade-offs. A dimension of software quality is maintainability. "
    "A directory organizes files in a hierarchical structure. A disaster recovery plan "
    "ensures business continuity. Discovery of vulnerabilities requires responsible disclosure. "

    "A disk stores data persistently even when powered off. Dismissal of security warnings "
    "can lead to serious consequences. The display is the primary output device for most "
    "computers. A distinction between frontend and backend development is common. "
    "Distribution of computing resources across regions improves latency. A disturbance "
    "in network connectivity affects all dependent services. A dive into source code "
    "reveals implementation details. The division of labor among team members must be clear. "
    "A document specifies requirements and design decisions. A domain name identifies "
    "a website on the internet. A donation to open-source projects supports community development. "
    "A dot in a domain name separates its components. A doubt about system reliability "
    "must be investigated thoroughly. A draft of an API specification should be reviewed "
    "before implementation. A drain on system resources can degrade performance. "
    "A dramatic shift in technology requires organizational adaptation. A drawing of the "
    "system architecture helps communicate design decisions. A dream of general artificial "
    "intelligence drives research forward. A dress rehearsal for system deployment "
    "helps identify issues. The drift of requirements over time causes project delays.",

    "cs_article_06":
    "The question of how to build reliable software has many answers. The microprocessor "
    "revolutionized computing by putting a CPU on a single chip. A network connects "
    "computers and enables communication between them. Inference in artificial intelligence "
    "draws conclusions from available data. A poll of industry experts predicts technology trends. "
    "A driver enables the operating system to communicate with hardware devices. A drop in "
    "performance may indicate a resource leak. Durability of data storage is essential "
    "for enterprise systems. A duty of software engineers is to write secure code. "
    "A dye is used in manufacturing circuit boards. Dynamic programming solves complex "
    "problems by breaking them into simpler subproblems. Eagerness to adopt new technologies "
    "must be balanced with stability. An ear of the microphone captures audio input. "
    "An editor is essential for writing and modifying code. An effect of good architecture "
    "is easier maintenance. An effort to improve code quality pays long-term dividends. "

    "An element of surprise in software projects is rarely positive. Elimination of bugs "
    "requires systematic testing. An embargo on technology exports affects global markets. "
    "An embryo of an idea can grow into a successful product. Emergency patches must be "
    "deployed carefully. Emotion in user experience design influences engagement. "
    "An empire of technology companies spans the globe. Employment opportunities in tech "
    "remain strong. An enclosure protects server hardware from environmental factors. "
    "An encyclopedia of programming knowledge helps developers solve problems. "
    "An endeavor to build better tools benefits the entire industry. An engine of "
    "innovation drives technological progress. An enterprise system must handle "
    "thousands of concurrent users. Entertainment technology has been transformed "
    "by streaming services. An entry in a log file records system events. "
    "An envelope of security protects data in transit. An epidemic of ransomware "
    "has affected organizations worldwide. An episode of system downtime "
    "can be costly. An equal sign assigns values in programming.",

    "cs_article_07":
    "Optical fibers transmit data at the speed of light across continents. Bureaucracy in "
    "large organizations can slow technology adoption. Assessment of project risks should "
    "be conducted regularly. A studio of developers works collaboratively on software projects. "
    "A workpiece in manufacturing is shaped by computer-controlled tools. A book of "
    "specifications guides development. The era of cloud computing has democratized access "
    "to powerful infrastructure. An error in code can cause unexpected behavior. "
    "An essay on software architecture explores design principles. An essential component "
    "of DevOps is continuous integration. Establishment of coding standards improves "
    "team productivity. An estimate of project timeline must account for testing. "
    "An evaluation of tools helps teams make informed choices. An event in system "
    "monitoring triggers automated responses. Evidence of a security issue demands investigation. "
    "Evolution of technology follows an accelerating pace. An examination of requirements "
    "precedes design work. An example in documentation helps users understand functionality. "

    "Excess complexity is the enemy of reliable software. Exchange of data between "
    "systems requires standardized formats. Exciting developments in quantum computing "
    "promise transformative change. Exclusion of security testing from the development "
    "cycle is risky. An excursion into the codebase reveals areas for improvement. "
    "Execution of a well-designed plan leads to project success. An exhibition of new "
    "technologies showcases industry innovation. An exit strategy for legacy systems "
    "should be planned in advance. Expansion of infrastructure must anticipate future growth. "
    "An expense of maintaining outdated systems drains resources. An experiment in "
    "software methodology can reveal better approaches. Expert knowledge is essential "
    "for complex technical decisions. An explanation of technical concepts should "
    "be accessible to stakeholders. Exploration of alternatives precedes final design "
    "decisions. An explosion in data volume requires scalable storage solutions. "
    "Exposure to diverse technologies makes better engineers. An extension of a "
    "platform adds new capabilities.",

    "cs_article_08":
    "A record of system activity is essential for debugging and auditing. Production "
    "deployments must be carefully orchestrated. Access to data must be properly "
    "controlled and authenticated. An action in response to a security incident "
    "must be swift and decisive. A career in software development requires continuous "
    "learning. A face of modern computing is the smartphone. A facility for data "
    "processing must be reliable and secure. A factor in system design is scalability. "
    "A factory of software production follows established processes. Fairness in "
    "algorithm design is increasingly important. Faith in technology must be earned "
    "through reliability. A fallback plan ensures continuity during outages. "
    "A fan of technology follows industry trends closely. A fault in a distributed "
    "system can cascade. A feature of good design is simplicity. A fee for cloud "
    "services must be managed carefully. A female engineer brings valuable perspective "
    "to development teams. A fence of security protects network perimeters. "

    "A fever of innovation drives the technology industry forward. A few lines of "
    "code can have enormous impact. A field of computer science offers many specializations. "
    "Fierce competition in the tech industry benefits consumers. A figure of merit for "
    "algorithms is their efficiency. A file stores data in a structured format. "
    "A filter processes data to extract relevant information. A final review before "
    "deployment catches overlooked issues. Financial technology has transformed banking. "
    "A finding from usability testing informs design improvements. A finger of "
    "suspicion for security breaches often points to human error. The finish of a "
    "software project brings satisfaction. A fire of innovation burns brightest in "
    "startups. A firm foundation in fundamentals makes better engineers. "
    "The first principle of system design is reliability. A fish of unusual "
    "complexity represents a challenging algorithm. A fit between technology "
    "and business needs determines project success. A fix for a critical bug "
    "must be deployed urgently. A flag in system configuration controls behavior.",

    "cs_article_09":
    "Democracy in open-source development means anyone can contribute. The divide "
    "between frontend and backend development continues to blur. An array is a "
    "fundamental data structure in programming. The acquisition of technology "
    "companies reshapes industry landscapes. An engineer must balance innovation "
    "with reliability. A flash of insight can solve a difficult programming problem. "
    "A flat organizational structure promotes collaboration. A flaw in system "
    "design must be identified early. Flexibility in architecture enables future "
    "changes. A flow of data through a pipeline must be monitored. A focus on "
    "user experience distinguishes great products. A fold in a complex system "
    "represents a layer of abstraction. A folk tale among programmers warns "
    "against premature optimization. A fool of consistency is the hobgoblin of "
    "little minds. A foot of cable connects devices to the network. "

    "A force of technological change is unstoppable. A forecast of technology "
    "trends guides investment decisions. A fork of an open-source project creates "
    "a new development path. A form of data storage must match access patterns. "
    "A formula for success in tech includes continuous learning. A fortnight "
    "of intensive development precedes major releases. A foundation of computer "
    "science is the theory of computation. A fraction of a second can determine "
    "system responsiveness. A frame in animation represents a single moment. "
    "A framework provides structure for application development. Freedom to "
    "experiment drives innovation in technology. A freezer of data storage "
    "preserves information for the long term. A freight of data moves across "
    "the internet constantly. Frequency of updates depends on release cycles. "
    "A friction in user experience causes abandonment. A frog of a problem "
    "is best eaten first thing in the morning. A frontier of technology "
    "is always expanding. A frown of confusion from users indicates poor design.",

    "cs_article_10":
    "The formation of a technology startup begins with an idea. An initiative to "
    "adopt cloud-native architecture requires planning. A laptop is the primary "
    "tool for most developers. To delete data permanently, secure erasure methods "
    "are required. The climb in computing performance follows an exponential curve. "
    "A furnace of innovation burns in research laboratories. A furniture of the "
    "modern office includes ergonomic workstations. A gain in efficiency through "
    "automation is significant. A game engine renders realistic graphics in real time. "
    "A gap in security must be identified through regular audits. A garbage collector "
    "automatically manages memory in many languages. A garment of protection against "
    "ESD is required in hardware labs. A gas of intellectual property law surrounds "
    "software patents. A gate of logic performs Boolean operations. A gathering of "
    "developers at conferences shares knowledge. A gene of innovation is curiosity. "

    "A generation of technology advances every few years. A gentleman of the old "
    "school of programming wrote in assembly. A gesture of user input on touch "
    "screens enables intuitive interaction. A giant of industry like Microsoft "
    "shapes technology direction. A gift of open-source software benefits everyone. "
    "A girl in STEM represents the future of technology. A glance at system metrics "
    "reveals performance issues. A glass of fiber optics carries data as light. "
    "A goal of system design is to maximize reliability. A goat of a problem "
    "is finding the root cause of an intermittent bug. A gold standard for "
    "security is end-to-end encryption. A good practice in coding is regular review. "
    "A government of technology standards ensures interoperability. "
    "A grade of software quality must be measured. A grain of truth in every "
    "bug report helps diagnosis. A gram of prevention is worth a kilogram of cure. "
    "A graph of dependencies reveals system architecture.",

    "cs_article_11":
    "An upgrade of system components can extend the life of a computer. A stereo "
    "audio system processes multiple channels of sound. An accessory like a mouse "
    "enhances user interaction. A drill of practice makes perfect in programming. "
    "At the outset of a project, requirements must be clearly defined. "
    "A habit of writing clean code pays dividends in maintenance. "
    "A hall of fame recognizes pioneers in computing. A halt in production "
    "must be avoided through redundancy. A hammer of criticism falls on insecure code. "
    "A hand of assistance from senior developers helps juniors grow. "
    "A handful of programming languages dominate the industry. "
    "A handle of a user interface element enables interaction. "
    "A hardware component must be compatible with the system. "
    "A harvest of benefits comes from investing in security. "
    "A haste to deploy can introduce defects. "
    "A hazard of computing is cybersecurity threats. "
    "A headquarters of technology companies often hosts innovation labs. "
    "A health check of system components should be automated. "
    "A heap of data must be managed efficiently. "

    "A hearing of patent disputes shapes software law. "
    "A heart of a computer is the central processor. "
    "A heat of competition drives technology innovation. "
    "A heaven of abstraction separates programmers from hardware. "
    "A height of ambition in technology is building general AI. "
    "A heir of previous systems inherits technical debt. "
    "A hell of debugging is concurrency issues. "
    "A help system guides users through application features. "
    "A herd of containers runs on orchestration platforms. "
    "A heritage of Unix influences modern operating systems. "
    "A hierarchy of memory determines system performance. "
    "A highlight of modern development is continuous deployment. "
    "A hill of technical debt must be climbed gradually. "
    "A hint of a solution often comes from the problem itself. "
    "A hip of innovation is the startup ecosystem. "
    "A hire of skilled developers is crucial for success. "

    "A historian of computing preserves knowledge of early systems. "
    "A hit of dopamine comes from solving a difficult bug. "
    "A hive of activity in the tech industry is Silicon Valley. "
    "A hobby of programming can become a rewarding career. "
    "A hole in security must be patched immediately. "
    "A home of data is the database. "
    "A honor of open-source contribution is community recognition. "
    "A hook of a plugin system extends application functionality. "
    "A hope of AI research is beneficial general intelligence. "
    "A horizon of computing possibilities expands daily.",

    "cs_article_12":
    "A plain of possibilities opens when learning to program. "
    "Engineers consult documentation regularly to solve problems. "
    "A periodical publication keeps developers informed of industry trends. "
    "Rigid adherence to outdated practices hinders innovation. "
    "A trial of a new methodology should be conducted on a small project. "
    "A host of challenges faces every software development team. "
    "A house of code must be kept clean and organized. "
    "A hue of user interface design influences brand perception. "
    "A hull of protection around sensitive data is encryption. "
    "A humor of programmers is often appreciated only by peers. "
    "A hunger for knowledge drives continuous learning in tech. "
    "A hunt for bugs requires patience and systematic thinking. "
    "A hurt of a security breach affects user trust. "
    "A husband of technology and business creates successful products. "
    "A hypothesis in A/B testing guides product decisions. "
    "A ice of data must be broken before analysis can begin. "
    "A icon of modern computing is the smartphone. "
    "A idea of computing dates back to ancient times. "
    "A illustration of architecture helps communicate design. "
    "An image of a user interface must be rendered by the GPU. "
    "An imagination of what computing could be drives innovation. "
    "An imitation of intelligence is what AI systems achieve. "
    "An impact of technology on society is profound. "
    "An import of libraries extends programming language capabilities. "
    "An importance of testing cannot be overstated. "
    "An improvement in performance delights users. "
    "An impulse of electricity represents a bit of data. "
    "An inch of progress in AI requires miles of research. "
    "An incident of downtime must be investigated thoroughly. "
    "An inclination toward simplicity makes better engineers. "
    "An inclusion of diverse perspectives improves products. "
    "An income of data flows from user interactions. "
    "An increase in computing power follows Moore's Law. "
    "An independence of microservices enables independent deployments. "
    "An index speeds up database queries significantly. "
    "An indication of a memory leak is gradually degrading performance. "
    "An indifference to user experience leads to product failure.",
}

for aid, content in cs_articles.items():
    day = aid.replace('cs_article_', '')
    title = f'计算机科学 - Day {day}'
    wc = update_article(aid, title, content)
    link_words(aid, content, list(cs_words.keys()), cs_words)
    cur.execute('SELECT COUNT(*) FROM article_word_table WHERE article_id=?', (aid,))
    linked = cur.fetchone()[0]
    total_words = len(cs_words)
    print(f'  {aid}: {wc} article words, {linked}/{total_words} vocab words linked')

conn.commit()
print("CS done!")

# ============================================================
# LAW - Legal English (485 words, 12 articles)
# ============================================================
print("\n=== LAW module ===")
law_words = get_words('law')

law_articles = {
    "law_article_01":
    "A nervous witness must be treated with care during examination. To offend against "
    "a statute means to violate the law. Tolerance of diverse viewpoints is essential "
    "in a democratic society. The court will execute the judgment as written. An order "
    "from the judge must be followed by all parties. An orphan of the legal system is "
    "entitled to state protection. An ounce of prevention is worth a pound of cure in "
    "contract law. An outbreak of litigation can overwhelm the court system. "
    "An outcome of a fair trial is justice. An outline of a legal argument must be "
    "presented clearly. An output of the judicial process is a ruling. "
    "An outside perspective can help resolve legal disputes. "
    "An oven of controversy surrounds many landmark cases. "
    "An overall assessment of evidence guides the jury. "
    "An overcome of adversity through legal means is justice. "
    "An overlook of a crucial detail can change a case outcome. "

    "An overthrow of established precedent is rare but significant. "
    "A pace of legal reform must balance justice with stability. "
    "A pack of lawyers working together can achieve more. "
    "A packet of evidence must be properly documented. "
    "A pad of legal paper awaits the attorney's notes. "
    "A page of a contract must be read carefully before signing. "
    "A pain of litigation is the time and expense involved. "
    "A paint of courtroom drama is often exaggerated on television. "
    "A pair of opposing counsel face each other across the courtroom. "
    "A panel of judges hears appellate cases. "
    "A panic of defendants facing serious charges is understandable. "
    "A parade of witnesses testifies in a complex trial. "
    "A paragraph of a statute must be interpreted in context. "
    "A parallel can be drawn between different legal systems. "
    "A parcel of land is the subject of many property disputes. "
    "A pardon from the governor can set a prisoner free. "
    "A parent company may be liable for its subsidiaries. "
    "A park of public space is protected by municipal law. "
    "A parliament passes laws that shape society. "
    "A part of due process is the right to a fair hearing. "
    "A partner in a law firm shares both profits and liabilities. "
    "A party to a contract must fulfill their obligations. "
    "A passage of legislation requires parliamentary approval. "
    "A passenger injured in an accident may seek damages. "
    "A passion for justice drives many legal professionals.",

    "law_article_02":
    "The golden rule of statutory interpretation guides courts in ambiguous cases. "
    "A sponsor of a bill guides it through the legislative process. The gown worn by "
    "judges symbolizes the authority of the court. To oppress a minority group is a "
    "violation of fundamental rights. The court must determine the facts before applying "
    "the law. A passport is a document that establishes citizenship. A patent protects "
    "an invention from unauthorized use. A path of legal reasoning must be clearly articulated. "
    "A patience of the court is not unlimited during proceedings. A pattern of behavior "
    "can establish intent in criminal cases. A pause in proceedings allows for "
    "settlement negotiations. A pavement of the public square is subject to "
    "municipal regulations. A paw of the law reaches across jurisdictions. "
    "A payment of damages compensates the injured party. A peace of society depends "
    "on the rule of law. A peak of the legal profession is arguing before the Supreme Court. "

    "A peasant in feudal times had limited legal rights. A peculiar aspect of common "
    "law is its reliance on precedent. A penalty for breaking the law must be proportionate. "
    "A penetration of systemic injustice requires persistent effort. "
    "A penny of damages may be awarded in symbolic cases. "
    "A pension of retired judges reflects their service. "
    "A people of a nation are governed by its laws. "
    "A perception of fairness is essential for public trust. "
    "A period of limitations bars stale claims. "
    "A permission from the court is required for certain actions. "
    "A person of sound mind can enter into contracts. "
    "A petition to the court initiates legal proceedings. "
    "A philosopher of law examines the nature of justice. "
    "A phone of legal advice hotlines provides access to justice. "
    "A photograph of evidence must be authenticated. "
    "A phrase of the statute is subject to interpretation. "
    "A piece of evidence can make or break a case. "
    "A pillar of justice is the presumption of innocence. "
    "A pin of a badge identifies a law enforcement officer. "
    "A pioneer of legal thought shapes the development of law. "
    "A pipe of the courthouse plumbing may leak metaphorically. "
    "A pit of despair for defendants is wrongful conviction. "
    "A pitch of argument must persuade the judge or jury. "
    "A place of law is essential for civilized society.",

    "law_article_03":
    "The power of the court to interpret law is fundamental. A post of judge carries "
    "great responsibility. A flare of public interest in a case can influence proceedings. "
    "A garden of legal principles grows from precedent. To withstand scrutiny, "
    "evidence must be properly collected and preserved. A place of trial must be "
    "determined by proper venue rules. A plaintiff brings a civil action seeking "
    "redress. A plan of legal strategy must be formulated before trial. "
    "A platform of legal arguments supports a case. A play of courtroom drama "
    "follows established rules of procedure. A plea of guilty or not guilty "
    "enters the criminal record. A pleasure of legal scholarship is the pursuit "
    "of justice. A pledge of professional conduct binds attorneys. "
    "A plot of land is often the subject of property disputes. "
    "A pluck of courage is needed to face a jury. "
    "A plug of legal loopholes requires legislative action. "

    "A plunge into legal research reveals the depth of the law. "
    "A pocket of judicial discretion exists in sentencing. "
    "A poem of justice is written in the language of law. "
    "A point of law must be argued before the court. "
    "A pole star of constitutional interpretation guides judges. "
    "A policy of deterrence underlies criminal sentencing. "
    "A polish of legal arguments comes with practice. "
    "A pond of legal questions surrounds every case. "
    "A pool of potential jurors is summoned for selection. "
    "A poor defendant is entitled to legal representation. "
    "A pop of publicity can affect a high-profile case. "
    "A portion of the judgment addresses damages. "
    "A portrait of justice is often depicted as blind. "
    "A position of judge requires impartiality and wisdom. "
    "A possession of illegal substances is a criminal offense. "
    "A possibility of appeal exists after a final judgment. "
    "A post of legal advisor carries ethical obligations. "
    "A pot of legal remedies is available to injured parties. "
    "A pound of flesh is a metaphor for strict contractual terms. "
    "A poverty of legal aid funding affects access to justice. "
    "A powder of forensic evidence must be carefully analyzed. "
    "A power of attorney authorizes someone to act on another's behalf. "
    "A practice of law requires admission to the bar. "
    "A praise of the legal profession is its role in upholding justice.",

    "law_article_04":
    "Murder is the most serious crime in common law. A person's nationality determines "
    "which laws apply to them. Liberty is a fundamental right protected by the constitution. "
    "A prisoner retains certain rights even while incarcerated. A valid contract requires "
    "offer, acceptance, and consideration. A preference in contract interpretation "
    "favors the plain meaning of the words. A prejudice of the jury must be avoided "
    "through careful selection. A premier of the legal system is the presumption of "
    "innocence. A premise of criminal law is that intent matters. A premium of "
    "insurance protects against legal liability. A preparation of a case requires "
    "thorough investigation. A prescription of the statute of limitations bars old "
    "claims. A presence of legal counsel is a constitutional right. "
    "A preservation of evidence is crucial for a fair trial. "

    "A president signs bills into law or vetoes them. "
    "A press of public opinion can influence legal outcomes. "
    "A pressure of litigation drives many settlements. "
    "A presumption of innocence is a bedrock principle. "
    "A prevention of crime is better than punishment. "
    "A pride of the legal profession is its ethical standards. "
    "A priest of justice is another name for a judge. "
    "A prime concern of contract law is enforcing agreements. "
    "A prince of the legal realm is the principle of stare decisis. "
    "A principal in criminal law can be charged as an accomplice. "
    "A principle of equity supplements common law. "
    "A print of a fingerprint can identify a suspect. "
    "A prior conviction can enhance a sentence. "
    "A prison sentence must be proportionate to the crime. "
    "A privacy of legal communications is protected privilege. "
    "A privilege against self-incrimination is a constitutional right. "
    "A prize of a civil judgment is monetary damages. "
    "A probability of success affects settlement negotiations. "
    "A probe of prosecutorial misconduct is conducted internally. "
    "A problem of legal interpretation arises when statutes are ambiguous. "
    "A proceeding in court follows established rules. "
    "A process of appeals ensures review of errors. "
    "A product of the legislative process is statutory law. "
    "A profession of law requires continuous education. "
    "A profit of legal practice is not the primary motivation. "
    "A program of legal reform addresses systemic issues. "
    "A progress of a case through the courts can be slow.",

    "law_article_05":
    "Sin in a legal context is distinct from crime, as law addresses public wrongs. "
    "A lobby of interest groups can influence legislation. A respondent in an appeal "
    "must defend the lower court's decision. An attorney must represent their client "
    "zealously within ethical bounds. To forge a signature is a criminal offense. "
    "A project of law reform requires extensive consultation. A promise in a contract "
    "creates a legal obligation. A promoter of a company has legal duties. "
    "A prompt of legal proceedings begins with filing a complaint. "
    "A proof of evidence must meet the required standard. "
    "A propaganda of misinformation can prejudice a jury. "
    "A property of legal systems is their stability over time. "
    "A proposal for a new law must pass through parliament. "
    "A prosecution must prove guilt beyond reasonable doubt. "
    "A prospect of appeal gives hope to unsuccessful litigants. "

    "A protection of rights is the primary function of law. "
    "A protest against injustice is protected by law. "
    "A provision of the statute must be read in context. "
    "A public of citizens is bound by the laws of the land. "
    "A pull of precedent guides judicial decision-making. "
    "A pump of legal aid funding must be primed by government. "
    "A punch of a criminal conviction has lifelong consequences. "
    "A punishment must fit the crime. "
    "A pupil of the law must study diligently. "
    "A purchase of property requires a valid contract. "
    "A purpose of criminal law is to deter wrongdoing. "
    "A pursuit of justice is the highest calling of the bar. "
    "A push of legal reform comes from societal change. "
    "A quality of a fair trial is impartial adjudication. "
    "A quantity of evidence must be sufficient to prove the case. "
    "A quarrel of legal interpretation is resolved by courts. "
    "A quarter of a century can pass in a lengthy legal dispute. "
    "A queen of the legal realm is the principle of justice. "
    "A quest for justice motivates many legal professionals. "
    "A question of law is for the judge to decide. "
    "A queue of cases awaits the court's attention. "
    "A quick resolution of disputes benefits all parties. "
    "A quota of cases a judge handles is increasingly heavy. "
    "A quote from precedent supports legal arguments. "
    "A race of litigation must proceed according to procedural rules.",

    "law_article_06":
    "A fitting punishment must be proportionate to the offense. Parties must conform "
    "their conduct to the requirements of the law. A blaze of controversy surrounds "
    "many landmark judicial decisions. To whitewash a scandal is to obstruct justice. "
    "The tone of a judicial opinion reflects the court's reasoning. A rack of legal "
    "volumes lines the library of every law firm. A radiation of legal principles "
    "extends from core constitutional values. A rage of injustice can inspire legal reform. "
    "A raid by law enforcement must be conducted with proper warrant. "
    "A rail of the bar separates the courtroom from the gallery. "
    "A rain of appeals follows controversial decisions. "
    "A raise of ethical standards improves legal practice. "
    "A range of sentences is available for most crimes. "
    "A rank of judges includes trial and appellate levels. "
    "A rap of the gavel signals the opening of court. "

    "A rate of successful appeals varies by jurisdiction. "
    "A ratification of a treaty requires legislative approval. "
    "A ratio of the judgment explains the court's reasoning. "
    "A raw of legal data must be organized for analysis. "
    "A ray of hope for the accused is competent legal representation. "
    "A razor of Ockham is applied in legal interpretation. "
    "A reach of the law extends to all citizens. "
    "A reaction to a court decision can shape public policy. "
    "A reader of legal texts must pay close attention to detail. "
    "A realm of administrative law governs government agencies. "
    "A rear of the courtroom is where the public sits. "
    "A reason for a decision must be stated in the judgment. "
    "A rebel against legal authority faces consequences. "
    "A receipt of evidence must be properly documented. "
    "A reception of legal arguments by the court determines outcomes. "
    "A recess of court allows for settlement discussions. "
    "A recipe for legal disaster is ignoring procedural rules. "
    "A recognition of rights is the first step to their protection. "
    "A record of proceedings is kept for appeal purposes. "
    "A recovery of damages is the goal of civil litigation. "
    "A red of the judicial robe symbolizes authority. "
    "A reduction of the sentence may be granted for cooperation. "
    "A reef of legal obstacles can sink a poorly prepared case. "
    "A reel of video evidence must be authenticated before admission.",

    "law_article_07":
    "The penalty for a crime must be established by law before conviction. "
    "Integrity is the highest virtue of a legal professional. A repeal of "
    "an outdated law requires legislative action. The rule of law is the "
    "foundation of civilized society. Improper conduct by an attorney may "
    "result in disciplinary action. A reference to precedent guides judicial "
    "decision-making. A reform of legal institutions must balance tradition "
    "with progress. A regard for human rights informs modern jurisprudence. "
    "A regime of legal regulation governs business activities. "
    "A register of judgments is maintained by the court. "
    "A regret of the accused does not undo the crime. "
    "A regulation of commercial activity is within state power. "
    "A rejection of a legal argument must be explained. "
    "A relation of law to justice is the subject of philosophical debate. "
    "A release of a prisoner on parole requires careful assessment. "

    "A relief of damages compensates for civil wrongs. "
    "A religion of legal formalism emphasizes rule application. "
    "A reluctance of courts to intervene in political questions. "
    "A remainder of the estate goes to residual beneficiaries. "
    "A remark of the judge from the bench carries great weight. "
    "A remedy for breach of contract is damages or specific performance. "
    "A remembrance of legal principles guides practicing attorneys. "
    "A removal of a judge requires impeachment proceedings. "
    "A renewal of the court's commitment to justice is constant. "
    "A rent of legal services can be costly for litigants. "
    "A repair of legal wrongs is the purpose of civil remedies. "
    "A repeat of a criminal offense leads to enhanced penalties. "
    "A replacement of outdated statutes modernizes the law. "
    "A report of a case is published in official reporters. "
    "A representation of clients requires zealous advocacy. "
    "A republic is governed by laws, not by individuals. "
    "A reputation of the legal profession depends on ethical conduct. "
    "A request for judicial review must be timely filed. "
    "A requirement of standing limits who can bring cases. "
    "A rescue of the rule of law is a collective responsibility. "
    "A research of legal questions is the foundation of advocacy. "
    "A reservation of rights preserves legal arguments. "
    "A residence of the court is usually in the capital city. "
    "A resolution of disputes through litigation is not always ideal. "
    "A respect for precedent is a hallmark of common law systems.",

    "law_article_08":
    "To commit a crime requires both act and intent. A wall of separation exists "
    "between the judiciary and the legislature. A judge must be impartial in "
    "conducting proceedings. An ideal of justice guides the development of law. "
    "A criminal must be held accountable for their actions. A response to a "
    "legal claim must be filed within prescribed time limits. A rest of "
    "the case after evidence presentation awaits the verdict. A restoration "
    "of rights follows completion of a sentence. A restraint of trade is "
    "regulated by competition law. A result of a fair trial is either "
    "conviction or acquittal. A retail of goods is governed by consumer "
    "protection laws. A retention of legal counsel is a constitutional right. "

    "A retirement of a judge leaves a vacancy on the bench. "
    "A retreat of legal certainty occurs when laws constantly change. "
    "A return of the verdict is the climax of a trial. "
    "A reveal of evidence must comply with disclosure rules. "
    "A revenue of the court comes from filing fees. "
    "A reverse of a conviction on appeal requires legal error. "
    "A review of a case by a higher court corrects errors. "
    "A revolution in legal thinking changes how law is understood. "
    "A reward of legal practice is serving the cause of justice. "
    "A rhythm of legal terms follows the court calendar. "
    "A rib of the law's skeleton is procedural rules. "
    "A rice of legal fees can burden litigants. "
    "A ride of litigation can be long and expensive. "
    "A ridge of precedent creates the landscape of common law. "
    "A rifle of legal arguments must be aimed precisely. "
    "A right of appeal is fundamental to due process. "
    "A ring of legal ethics surrounds the practice of law. "
    "A riot of public anger can lead to legal reform. "
    "A rise of international law governs relations between states. "
    "A risk of litigation deters some from pursuing valid claims. "
    "A rival of the common law is the civil law system. "
    "A river of litigation flows through the courts. "
    "A road of legal precedent guides future decisions. "
    "A roar of public opinion can influence judicial appointments. "
    "A robbery of rights is a violation of fundamental freedoms. "
    "A rock of legal certainty is the principle of stare decisis. "
    "A rod of judicial authority is the gavel. "
    "A role of the lawyer is to advocate for the client. "
    "A roll of attorneys admitted to the bar is maintained by the court.",

    "law_article_09":
    "Courts evaluate evidence to determine the facts of a case. A legal institute "
    "conducts research and publishes scholarly work. The frame of a legal argument "
    "determines its persuasive force. A column of the constitution establishes "
    "the structure of government. Absolute rights are rare in law, as most are "
    "subject to reasonable limitations. A rope of legal reasoning ties facts to "
    "conclusions. A rose of justice blooms in the garden of law. A rotation of "
    "judges among courts provides diverse experience. A rough of a legal draft "
    "must be refined before filing. A round of negotiations can lead to settlement. "
    "A routine of legal practice must adapt to changing circumstances. "
    "A row of precedents lines the path of legal development. "

    "A royal commission of inquiry investigates matters of public concern. "
    "A rubber of legal rules must be applied flexibly in some cases. "
    "A rudder of judicial interpretation guides statutory application. "
    "A ruin of a legal career follows ethical violations. "
    "A rule of conduct is prescribed by law. "
    "A rumor of a new regulation can affect market behavior. "
    "A run of successful appeals is rare but possible. "
    "A rupture of diplomatic relations affects treaty obligations. "
    "A rust of legal knowledge must be polished through study. "
    "A sack of legal documents must be carefully preserved. "
    "A sacrifice of liberty for security is the subject of legal debate. "
    "A saddle of legal obligations rests on every citizen. "
    "A safe of evidence must be securely maintained. "
    "A safety of legal certainty is valued by businesses. "
    "A saga of litigation can span years or decades. "
    "A sail of legal argument catches the wind of precedent. "
    "A sake of justice requires fair proceedings. "
    "A salary of a judge reflects the dignity of the office. "
    "A sale of property requires a valid contract. "
    "A salt of legal wisdom is preserved in precedent. "
    "A salute to the rule of law is respect for court decisions. "
    "A sample of legal writing demonstrates analytical skill. "
    "A sanction of the court enforces compliance with orders. "
    "A satisfaction of a judgment requires payment of damages. "
    "A saucer of legal principle accompanies every substantive rule. "
    "A saving of legal costs is possible through alternative dispute resolution. "
    "A scale of justice must be balanced and impartial. "
    "A scandal of corruption undermines public trust in the legal system.",

    "law_article_10":
    "Heroin trafficking carries severe penalties under criminal law. A clause in a "
    "contract defines the rights and obligations of parties. A witness may testify "
    "about facts within their personal knowledge. The speed of legal proceedings "
    "affects access to justice. A party is entitled to a fair hearing before an "
    "impartial tribunal. A scene of a crime must be secured and investigated properly. "
    "A scent of injustice motivates legal reform efforts. A schedule of court "
    "appearances must be carefully managed. A scheme of statutory interpretation "
    "guides judges in applying legislation. A scholar of law contributes to "
    "jurisprudential development. A science of legal reasoning requires careful logic. "
    "A scope of judicial review varies by jurisdiction. "

    "A screen of confidentiality protects attorney-client communications. "
    "A screw of procedural requirements must be properly tightened. "
    "A scrutiny of legislative intent guides statutory interpretation. "
    "A seal of the court authenticates official documents. "
    "A search of premises requires a valid warrant. "
    "A season of legal reform follows major societal changes. "
    "A seat of the judiciary is an honorable position. "
    "A second of legal advice can prevent years of litigation. "
    "A secret of successful advocacy is thorough preparation. "
    "A section of a statute addresses specific legal issues. "
    "A security of legal rights is protected by the constitution. "
    "A seed of legal principle grows into a body of law. "
    "A seeker of justice must navigate complex legal procedures. "
    "A seizure of property must comply with legal requirements. "
    "A selection of jurors determines who will hear a case. "
    "A sense of justice is essential for fair adjudication. "
    "A sentence of the court must be proportionate to the offense. "
    "A sentiment of the legislature is expressed in statutory language. "
    "A separation of powers divides government authority. "
    "A series of precedents establishes legal doctrine. "
    "A servant of the court is every legal professional. "
    "A session of court is opened with formal announcements. "
    "A settlement of disputes avoids the need for trial. "
    "A shade of legal gray exists where statutes are ambiguous. "
    "A shaft of light from appellate review corrects trial errors. "
    "A shame of wrongful conviction haunts the legal system. "
    "A shape of justice evolves with societal values. "
    "A share of liability may be apportioned among defendants. "
    "A sharp of legal analysis distinguishes good advocates. "
    "A shave of costs through early settlement benefits both parties.",

    "law_article_11":
    "A bolt of legal reform can strike unexpectedly. Murder is both a moral wrong "
    "and a legal crime. To bully a witness is to obstruct justice. The verdict of "
    "the jury must be unanimous in criminal cases. Compulsory attendance at court "
    "is enforced by subpoena. A sheet of legal arguments forms the basis of a case. "
    "A shelf of law books supports legal research. A shell of corporate structure "
    "can protect personal assets. A shelter of legal rights protects vulnerable "
    "parties. A shield of immunity protects certain officials from lawsuits. "
    "A shift of legal burden requires careful procedural handling. "
    "A shine of justice illuminates the darkest cases. "
    "A ship of legal principle sails through uncertain waters. "

    "A shirt of the barrister's uniform is part of court attire. "
    "A shock of a criminal accusation can overwhelm the accused. "
    "A shoe of evidentiary rules must fit the facts of the case. "
    "A shoot of legal reform grows from societal need. "
    "A shore of legal certainty provides safe harbor. "
    "A shot of justice is delivered through court rulings. "
    "A shoulder of legal responsibility is borne by judges. "
    "A shout of injustice echoes through the halls of power. "
    "A shower of legal questions follows a complex case. "
    "A shudder of the legal system occurs when justice fails. "
    "A shut of the court doors prevents access to justice. "
    "A side of the case must be presented by each party. "
    "A siege of litigation can exhaust parties financially. "
    "A sight of justice is a courtroom in session. "
    "A sign of legal progress is the expansion of rights. "
    "A signal of a just society is the rule of law. "
    "A signature on a contract creates legal obligations. "
    "A significance of precedent is its binding authority. "
    "A silence of the law on a topic creates uncertainty. "
    "A silk of a barrister's gown represents professional achievement. "
    "A silver of legal principle is worth more than gold. "
    "A similarity between cases supports arguments by analogy. "
    "A sin of legal malpractice can destroy a career. "
    "A singer of justice is every advocate in court. "
    "A single precedent can change the course of law. "
    "A sink of legal resources is prolonged litigation. "
    "A sister of the bar is a fellow legal professional. "
    "A site of legal significance is the courthouse.",

    "law_article_12":
    "To yell in a courtroom disrupts proceedings. A pole of legal principle guides "
    "judicial decisions. Torture is prohibited by international law and fundamental "
    "human rights. A champion of justice fights for the rights of the oppressed. "
    "At dusk of a legal career, a judge reflects on a lifetime of service. "
    "A skill of legal drafting is developed through practice. "
    "A skin of legal protection covers basic human rights. "
    "A sky of legal possibility opens for creative advocates. "
    "A slate of legal reforms can transform the justice system. "
    "A slave of precedent must still consider justice. "
    "A sleep of justice is a nightmare for society. "
    "A slice of legal wisdom is found in every case. "

    "A slide of legal ethics must be carefully navigated. "
    "A slip of the tongue in court can have serious consequences. "
    "A slope of legal arguments can be slippery. "
    "A smell of injustice is unmistakable in society. "
    "A smile of justice is the fair resolution of disputes. "
    "A smoke of legal confusion clears with proper analysis. "
    "A smooth of legal procedure facilitates fair proceedings. "
    "A snake of legal technicality can trap the unwary. "
    "A snap of the judge's gavel silences the courtroom. "
    "A snow of legal documents buries the unprepared. "
    "A soap of legal ethics cleanses the profession. "
    "A society governed by law is a civilized society. "
    "A sock of legal principle must fit the facts. "
    "A soda of legal refreshment is found in just outcomes. "
    "A soil of legal precedent nourishes future decisions. "
    "A soldier of justice fights for the rule of law. "
    "A sole of the legal profession is service to justice. "
    "A solidarity of legal professionals strengthens the bar. "
    "A solution of legal disputes through negotiation is preferred. "
    "A song of justice echoes through courtrooms everywhere. "
    "A sort of legal reasoning depends on the case. "
    "A soul of the law is justice. "
    "A sound of legal argumentation fills appellate courtrooms. "
    "A soup of legal complexity requires careful analysis. "
    "A source of law includes statutes, regulations, and precedent. "
    "A space of legal discretion exists within statutory boundaries. "
    "A spark of legal insight can illuminate a difficult case. "
    "A speaker of the court must address the judge with respect. "
    "A spear of legal argument pierces the heart of the matter. "
    "A species of legal obligation is created by contract. "
    "A speech of closing arguments summarizes the case. "
    "A speed of legal change varies by jurisdiction. "
    "A spell of legal uncertainty can affect business decisions.",
}

for aid, content in law_articles.items():
    day = aid.replace('law_article_', '')
    title = f'法律英语 - Day {day}'
    wc = update_article(aid, title, content)
    link_words(aid, content, list(law_words.keys()), law_words)
    cur.execute('SELECT COUNT(*) FROM article_word_table WHERE article_id=?', (aid,))
    linked = cur.fetchone()[0]
    total_words = len(law_words)
    print(f'  {aid}: {wc} article words, {linked}/{total_words} vocab words linked')

conn.commit()
print("\n=== ALL DONE ===")

# Summary
for mod in ['bio', 'cs', 'law']:
    cur.execute('SELECT COUNT(*) FROM article_word_table WHERE article_id LIKE ?', (f'{mod}_%',))
    linked = cur.fetchone()[0]
    cur.execute('SELECT COUNT(*) FROM word_table WHERE scope_type="module" AND scope_id=?', (mod,))
    total = cur.fetchone()[0]
    print(f'{mod}: {linked}/{total} words linked')

conn.close()
