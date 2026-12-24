import 'package:introva/models/intro_topic.dart';

class TopicService {
  const TopicService();

  static const List<String> categories = [
    'All',
    'Core',
    'Career',
    'Workplace',
    'Written',
    'Education',
  ];

  static const List<String> dailyTips = [
    'Keep your intro under 30 seconds — leave room for a natural follow-up question.',
    'Start with a warm smile and steady eye contact before saying your name.',
    'Focus on how you help or what you are learning, not just your job title.',
    'Practice saying your introduction out loud once a day to build muscle memory.',
    'End with a friendly question to turn a monologue into a conversation.',
    'Adjust your tone to the setting: relaxed at mixers, structured in interviews.',
  ];

  String getDailyTip() {
    final index = DateTime.now().day % dailyTips.length;
    return dailyTips[index];
  }

  ({IntroTopic topic, PracticePrompt prompt}) getPromptOfTheDay() {
    final topics = getTopics();
    final pairs = <({IntroTopic topic, PracticePrompt prompt})>[
      for (final topic in topics)
        for (final prompt in topic.practicePrompts)
          (topic: topic, prompt: prompt),
    ];
    final now = DateTime.now();
    final dayOfYear = now.difference(DateTime(now.year, 1, 1)).inDays;
    return pairs[dayOfYear % pairs.length];
  }

  List<IntroTopic> getTopics() {
    return const [
      IntroTopic(
        id: 'elevator_pitch',
        title: 'Elevator Pitch',
        subtitle: 'Introduce yourself clearly in 30 seconds.',
        category: 'Core',
        iconKey: 'flash',
        colorValue: 0xFF6366F1,
        durationMinutes: 4,
        difficulty: 'Beginner',
        whyItMatters:
            'A short, clear introduction helps people quickly understand who you are, what you do, and why they should remember you — whether in a hallway, event, or quick call.',
        keyTips: [
          'Aim for 3 to 4 simple sentences (about 20–30 seconds).',
          'Skip heavy jargon so anyone can follow along.',
          'Highlight one concrete skill, project, or strength.',
          'Close with a goal or friendly question.',
        ],
        structureSteps: [
          StructureStep(
            label: '1. Greeting & Name',
            prompt: 'Start warmly with your name and role.',
            example: 'Hi, I am Maya Patel, a final-year computer science student.',
          ),
          StructureStep(
            label: '2. Value & Focus',
            prompt: 'Share what you work on or enjoy solving.',
            example: 'I build simple mobile apps that help students stay organized.',
          ),
          StructureStep(
            label: '3. Next Step',
            prompt: 'End with what you are looking for or a question.',
            example:
                'I am exploring junior Flutter internships and would love to hear about your team.',
          ),
        ],
        exampleIntro:
            'Hi, I am Maya Patel, a final-year computer science student. I focus on building simple, user-friendly mobile apps that help students organize their daily routines. Right now, I am looking for a Flutter internship where I can contribute and keep learning — what projects is your team working on?',
        practicePrompts: [
          PracticePrompt(
            id: 'ep_1',
            question:
                'Write a 30-second pitch for someone you just met at a local tech meetup.',
            hint: 'Include your name, your current focus, and one curiosity question.',
            checklist: [
              'States name clearly',
              'Mentions current role or focus',
              'Can be read aloud in under 30 seconds',
              'Ends with a friendly closing line',
            ],
          ),
          PracticePrompt(
            id: 'ep_2',
            question:
                'Adapt your pitch for a non-technical family friend who asks what you do.',
            hint: 'Replace technical words with everyday outcomes.',
            checklist: [
              'Uses plain everyday language',
              'Explains the benefit of your work',
              'Sounds warm and natural',
            ],
          ),
          PracticePrompt(
            id: 'ep_3',
            question:
                'Deliver a 15-second ultra-short pitch when you only have one quick moment in a hallway.',
            hint: 'Keep only your name, core strength, and current goal.',
            checklist: [
              'No more than 2 short sentences',
              'Easy to remember',
              'Sounds confident without rushing',
            ],
          ),
        ],
      ),
      IntroTopic(
        id: 'job_interview',
        title: 'Job Interviews',
        subtitle: 'Confidently answer "Tell me about yourself."',
        category: 'Career',
        iconKey: 'briefcase',
        colorValue: 0xFF0EA5E9,
        durationMinutes: 6,
        difficulty: 'Intermediate',
        whyItMatters:
            'Most interviews open with "Tell me about yourself." A well-structured answer sets a confident tone and guides the interviewer toward your strongest experiences.',
        keyTips: [
          'Use the Present → Past → Future formula.',
          'Keep it relevant to the role you are applying for.',
          'Avoid reciting your entire resume word for word.',
          'Finish by explaining why this specific role excites you.',
        ],
        structureSteps: [
          StructureStep(
            label: '1. Present',
            prompt: 'Share your current role, studies, or recent focus.',
            example:
                'I am currently studying B.Sc. Information Technology and building cross-platform apps.',
          ),
          StructureStep(
            label: '2. Past',
            prompt: 'Mention 1–2 relevant achievements or experiences.',
            example:
                'In my last campus project, I led the UI design and improved task completion speed.',
          ),
          StructureStep(
            label: '3. Future',
            prompt: 'Connect your background to the role ahead.',
            example:
                'I am excited to bring that hands-on mindset to your junior developer role.',
          ),
        ],
        exampleIntro:
            'I am a recent IT graduate who enjoys turning everyday problems into clean mobile experiences. During my final year, I built an offline study planner in Flutter and collaborated with three classmates to test it with students. Now I am excited to join a supportive product team where I can grow as a developer and contribute to real users.',
        practicePrompts: [
          PracticePrompt(
            id: 'ji_1',
            question:
                'Draft your Present → Past → Future answer for your dream entry-level role.',
            hint: 'Highlight one project result you are proud of.',
            checklist: [
              'Covers Present, Past, and Future',
              'Mentions a concrete achievement',
              'Connects directly to the target role',
              'Under 90 seconds spoken aloud',
            ],
          ),
          PracticePrompt(
            id: 'ji_2',
            question:
                'Write a shorter 45-second version for a quick phone screening call.',
            hint: 'Lead with your strongest relevant skill.',
            checklist: [
              'Gets to the point quickly',
              'Shows enthusiasm for the role',
              'Easy to follow without pauses',
            ],
          ),
          PracticePrompt(
            id: 'ji_3',
            question:
                'Introduce yourself to a panel of 3 interviewers in a final round.',
            hint: 'Acknowledge everyone and tie your story to teamwork and impact.',
            checklist: [
              'Greets the panel warmly',
              'Mentions collaboration or leadership',
              'Ends by expressing readiness to contribute',
            ],
          ),
        ],
      ),
      IntroTopic(
        id: 'networking_event',
        title: 'Networking Events',
        subtitle: 'Start natural conversations at mixers and meetups.',
        category: 'Core',
        iconKey: 'groups',
        colorValue: 0xFF8B5CF6,
        durationMinutes: 5,
        difficulty: 'Beginner',
        whyItMatters:
            'Networking feels much easier when you have a relaxed opening line. People remember how easy you were to talk to more than a memorized speech.',
        keyTips: [
          'Keep it conversational, not salesy.',
          'Mention a shared context like the event or speaker.',
          'Ask an open-ended question right after introducing yourself.',
          'Listen actively and repeat the other person’s name.',
        ],
        structureSteps: [
          StructureStep(
            label: '1. Context Opener',
            prompt: 'Comment briefly on the event or session.',
            example: 'That talk on accessible design had so many practical tips.',
          ),
          StructureStep(
            label: '2. Quick Intro',
            prompt: 'Give your name and a bite-sized summary.',
            example: 'I am Arjun — I am learning UI development and mobile design.',
          ),
          StructureStep(
            label: '3. Hand-off Question',
            prompt: 'Invite them to share their story.',
            example: 'What brought you to today’s meetup?',
          ),
        ],
        exampleIntro:
            'Hi! I am Arjun — I really enjoyed that session on mobile usability. I am currently studying software development and experimenting with Flutter apps on the side. What brought you to this event today?',
        practicePrompts: [
          PracticePrompt(
            id: 'ne_1',
            question:
                'Write a casual opener for approaching someone during a coffee break at a conference.',
            hint: 'Reference the talk, food, or venue to feel natural.',
            checklist: [
              'Includes shared context',
              'Sounds relaxed and friendly',
              'Ends with an open-ended question',
            ],
          ),
          PracticePrompt(
            id: 'ne_2',
            question:
                'Introduce yourself when joining a group of three people already chatting.',
            hint: 'Wait for a natural pause, smile, and keep it light.',
            checklist: [
              'Politely asks to join',
              'Short 1-sentence intro',
              'Shows curiosity in their topic',
            ],
          ),
          PracticePrompt(
            id: 'ne_3',
            question:
                'Practice introducing yourself in a virtual breakout room on Zoom or Meet.',
            hint: 'Mention your city/campus and what you hope to learn from the session.',
            checklist: [
              'States name and location or background',
              'Keeps tone energetic for video',
              'Invites others to introduce themselves',
            ],
          ),
        ],
      ),
      IntroTopic(
        id: 'first_day_work',
        title: 'First Day at Work',
        subtitle: 'Make a warm first impression with new teammates.',
        category: 'Workplace',
        iconKey: 'wb_sunny',
        colorValue: 0xFFF59E0B,
        durationMinutes: 4,
        difficulty: 'Beginner',
        whyItMatters:
            'Introducing yourself clearly on day one helps colleagues understand how to work with you and shows openness to learning from the team.',
        keyTips: [
          'Share your role and what team you are joining.',
          'Mention one personal interest to stay approachable.',
          'Express curiosity about how the team works.',
        ],
        structureSteps: [
          StructureStep(
            label: '1. Name & Role',
            prompt: 'Say your name and your new position.',
            example: 'Hi everyone, I am Priya, joining as the new QA intern.',
          ),
          StructureStep(
            label: '2. Background / Fun Fact',
            prompt: 'Add a brief background note or hobby.',
            example: 'I come from a computer applications background and love cycling.',
          ),
          StructureStep(
            label: '3. Readiness',
            prompt: 'Show excitement to collaborate.',
            example: 'Looking forward to learning from all of you and jumping in!',
          ),
        ],
        exampleIntro:
            'Hi everyone, I am Priya and I am excited to join the team as a junior QA analyst. Previously, I worked on testing student web portals in college, and outside of work I love photography and hiking. Feel free to say hi anytime — I am looking forward to learning from all of you!',
        practicePrompts: [
          PracticePrompt(
            id: 'fd_1',
            question:
                'Write the short intro you would share during your first team welcome chat.',
            hint: 'Balance professionalism with one relatable detail.',
            checklist: [
              'States your new role',
              'Includes one relatable interest',
              'Expresses eagerness to collaborate',
            ],
          ),
          PracticePrompt(
            id: 'fd_2',
            question:
                'Draft a friendly Slack or Microsoft Teams message for the #introductions channel.',
            hint: 'Use short lines or bullets so teammates can skim easily.',
            checklist: [
              'Easy to read quickly',
              'Shares how teammates can reach you',
              'Warm and approachable tone',
            ],
          ),
          PracticePrompt(
            id: 'fd_3',
            question:
                'Introduce yourself to your new manager during your very first 1-on-1 meeting.',
            hint: 'Mention one strength and one area you are excited to learn.',
            checklist: [
              'Shares your working style briefly',
              'Mentions a learning goal',
              'Invites feedback early',
            ],
          ),
        ],
      ),
      IntroTopic(
        id: 'team_meetings',
        title: 'Team Meetings & Standups',
        subtitle: 'Speak up concisely in group calls and standups.',
        category: 'Workplace',
        iconKey: 'forum',
        colorValue: 0xFF10B981,
        durationMinutes: 4,
        difficulty: 'Beginner',
        whyItMatters:
            'In cross-functional meetings, not everyone knows your role. A crisp 15-second intro gives your updates immediate context and builds trust.',
        keyTips: [
          'State your name and what area you handle.',
          'Keep it brief so the meeting stays on schedule.',
          'Share what you are contributing to this project.',
        ],
        structureSteps: [
          StructureStep(
            label: '1. Name & Function',
            prompt: 'Identify yourself and your team.',
            example: 'I am Rohan from the mobile engineering team.',
          ),
          StructureStep(
            label: '2. Meeting Purpose',
            prompt: 'Mention why you are on this call.',
            example: 'I am handling the onboarding screens and ready to walk through progress.',
          ),
        ],
        exampleIntro:
            'Hi everyone, I am Rohan from the mobile team. I am leading the new onboarding screens for this release, and I am here today to share the latest prototype and gather your feedback.',
        practicePrompts: [
          PracticePrompt(
            id: 'tm_1',
            question:
                'Write a 15-second intro for a meeting with teammates from another department.',
            hint: 'Clarify your role and what you are contributing today.',
            checklist: [
              'States name and team',
              'Explains your role in the meeting',
              'Short enough for a group call',
            ],
          ),
          PracticePrompt(
            id: 'tm_2',
            question:
                'Practice a quick intro when joining a weekly standup as a guest contributor.',
            hint: 'Tie your intro directly to the task or milestone you are helping with.',
            checklist: [
              'Respects the meeting pace',
              'Names your current task clearly',
              'Offers to follow up if needed',
            ],
          ),
          PracticePrompt(
            id: 'tm_3',
            question:
                'Introduce yourself when taking over a project handoff from a colleague.',
            hint: 'Reassure the group you are up to speed and welcome questions.',
            checklist: [
              'Acknowledges the previous owner',
              'States next steps clearly',
              'Shows calm ownership',
            ],
          ),
        ],
      ),
      IntroTopic(
        id: 'written_intro',
        title: 'Emails & LinkedIn',
        subtitle: 'Write clear, polite self-introduction messages.',
        category: 'Written',
        iconKey: 'mail',
        colorValue: 0xFFEC4899,
        durationMinutes: 5,
        difficulty: 'Intermediate',
        whyItMatters:
            'Written introductions are often your very first touchpoint with recruiters, mentors, or clients. Clarity and politeness make people far more likely to reply.',
        keyTips: [
          'Keep paragraphs short — 2 to 3 lines max.',
          'Explain why you are reaching out early.',
          'End with a small, easy-to-answer call to action.',
          'Proofread names and greetings carefully.',
        ],
        structureSteps: [
          StructureStep(
            label: '1. Personalized Greeting',
            prompt: 'Address the person by name and context.',
            example: 'Hi Ms. Rao, I enjoyed your recent post on career growth in tech.',
          ),
          StructureStep(
            label: '2. Short Intro',
            prompt: 'State who you are in one clear sentence.',
            example: 'I am a second-year IT student building Flutter apps.',
          ),
          StructureStep(
            label: '3. Simple Ask',
            prompt: 'Close with a respectful, specific request.',
            example: 'Would you be open to a quick 10-minute chat or advice via message?',
          ),
        ],
        exampleIntro:
            'Hi Ms. Rao,\n\nI came across your recent post on preparing for software internships and found it really helpful. I am a final-year IT student currently building mobile apps with Flutter. If you have a moment, I would appreciate any advice on what recruiters look for in a starter portfolio.\n\nThank you for your time!\nBest, Shamitha',
        practicePrompts: [
          PracticePrompt(
            id: 'wi_1',
            question:
                'Draft a short LinkedIn connection note (under 300 characters) to a mentor.',
            hint: 'Mention what inspired you to reach out.',
            checklist: [
              'Uses the recipient’s name',
              'Explains who you are briefly',
              'Stays polite and concise',
            ],
          ),
          PracticePrompt(
            id: 'wi_2',
            question:
                'Write a cold email introducing yourself to a recruiter for a summer internship.',
            hint: 'Include a clear subject line and link or mention of one project.',
            checklist: [
              'Clear, specific subject line',
              'Highlights one relevant skill or project',
              'Includes a polite closing ask',
            ],
          ),
          PracticePrompt(
            id: 'wi_3',
            question:
                'Draft a 2-line bio for your LinkedIn headline or portfolio "About" section.',
            hint: 'Combine what you do, who you help, and what you are excited about.',
            checklist: [
              'Easy to scan in 5 seconds',
              'Free of buzzword clutter',
              'Reflects your current goal',
            ],
          ),
        ],
      ),
      IntroTopic(
        id: 'presentation_opener',
        title: 'Presentation Openers',
        subtitle: 'Hook your audience in the first 30 seconds.',
        category: 'Career',
        iconKey: 'mic',
        colorValue: 0xFFEF4444,
        durationMinutes: 6,
        difficulty: 'Intermediate',
        whyItMatters:
            'Opening a presentation with energy and clarity earns your audience’s attention immediately and reduces speaking nerves.',
        keyTips: [
          'Pause for one calm breath before speaking.',
          'Tell the audience what they will gain from listening.',
          'Connect your topic to a relatable question or scenario.',
        ],
        structureSteps: [
          StructureStep(
            label: '1. Hook',
            prompt: 'Start with a quick question or relatable fact.',
            example: 'Have you ever blanked out when someone asked you to introduce yourself?',
          ),
          StructureStep(
            label: '2. Speaker Intro',
            prompt: 'Share your name and why you care about the topic.',
            example: 'Good morning, I am Karthik, and today I am presenting Introva.',
          ),
          StructureStep(
            label: '3. Roadmap',
            prompt: 'Preview the main takeaway.',
            example: 'In the next five minutes, I will show how simple daily practice builds confidence.',
          ),
        ],
        exampleIntro:
            'Have you ever paused awkwardly when someone said, "Tell me about yourself"? Good morning everyone, I am Karthik. Over the past semester, I focused on making self-introduction practice simple and approachable. Today, I will walk you through how our app helps learners build confidence one topic at a time.',
        practicePrompts: [
          PracticePrompt(
            id: 'po_1',
            question:
                'Write a 3-sentence opener for presenting a college or work project.',
            hint: 'Use Hook → Intro → Main Takeaway.',
            checklist: [
              'Opens with an engaging hook',
              'Introduces yourself clearly',
              'Tells the audience what to expect',
            ],
          ),
          PracticePrompt(
            id: 'po_2',
            question:
                'Introduce yourself before answering a Q&A session at a seminar.',
            hint: 'Briefly thank the speaker and state your perspective.',
            checklist: [
              'Starts politely',
              'Short context about yourself',
              'Transitions smoothly to your question',
            ],
          ),
          PracticePrompt(
            id: 'po_3',
            question:
                'Draft an opener for a live app demo to judges or stakeholders.',
            hint: 'Lead with the real-world problem your app solves.',
            checklist: [
              'Mentions the user problem first',
              'Introduces yourself and your role',
              'Sets clear expectations for the demo',
            ],
          ),
        ],
      ),
      IntroTopic(
        id: 'campus_intro',
        title: 'Campus & Classroom',
        subtitle: 'Stand out in seminars, clubs, and group projects.',
        category: 'Education',
        iconKey: 'school',
        colorValue: 0xFF14B8A6,
        durationMinutes: 3,
        difficulty: 'Beginner',
        whyItMatters:
            'Classrooms and clubs are the safest places to practice speaking up. Building the habit early makes job interviews and workplace intros feel effortless.',
        keyTips: [
          'Share your name, major/year, and one topic you enjoy.',
          'Mention what you hope to learn from the class or club.',
          'Speak slightly slower than normal so everyone catches your name.',
        ],
        structureSteps: [
          StructureStep(
            label: '1. Basics',
            prompt: 'Give your name, department, and year.',
            example: 'Hello, I am Ananya, a second-year B.Sc. IT student.',
          ),
          StructureStep(
            label: '2. Interest',
            prompt: 'Share something you enjoy learning or doing.',
            example: 'I really enjoy UI design and solving practical app problems.',
          ),
          StructureStep(
            label: '3. Goal',
            prompt: 'Add what you look forward to this term.',
            example: 'I am excited to collaborate with everyone on our team project!',
          ),
        ],
        exampleIntro:
            'Hello everyone! I am Ananya, a second-year B.Sc. IT student. I really enjoy mobile app design and public speaking, and I am looking forward to learning with all of you and collaborating on our semester projects.',
        practicePrompts: [
          PracticePrompt(
            id: 'cc_1',
            question:
                'Write a friendly classroom intro for the first day of a new semester.',
            hint: 'Include your name, program, one interest, and a positive closing.',
            checklist: [
              'Mentions name and program',
              'Shares one interest or strength',
              'Warm and encouraging tone',
            ],
          ),
          PracticePrompt(
            id: 'cc_2',
            question:
                'Introduce yourself to a new student club or hackathon team.',
            hint: 'Share one skill you can contribute and what you want to build.',
            checklist: [
              'States what you can help with',
              'Shows teamwork mindset',
              'Energetic and concise',
            ],
          ),
          PracticePrompt(
            id: 'cc_3',
            question:
                'Draft a polite intro when meeting a professor or project mentor during office hours.',
            hint: 'Remind them of your class/section and clearly state why you stopped by.',
            checklist: [
              'States name and class/section',
              'Explains purpose respectfully',
              'Thanks them for their time',
            ],
          ),
        ],
      ),
    ];
  }
}
