// import 'package:flutter/cupertino.dart';

// class LoginScreen extends StatelessWidget {
//   const LoginScreen({super.key});

//   Widget build(BuildContext context) {
//     return CupertinoPageScaffold(
//       navigationBar: const CupertinoNavigationBar(
//         // middle: Text('Login'),
//       ),
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           CupertinoTextField(
//             placeholder: 'Email',
//             prefix: Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: Icon(CupertinoIcons.mail),
//             ),
//           ),
//           const SizedBox(height: 16),
//           CupertinoTextField(
//             placeholder: 'Password',
//             obscureText: true,
//             prefix: Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: Icon(CupertinoIcons.lock),
//             ),
//           ),
//           const SizedBox(height: 32),
//           CupertinoButton.filled(
//             child: const Text('Login'),
//             onPressed: () {
//               // Handle login
//               Navigator.pushNamedAndRemoveUntil(
//                 context,

//                 "snd",
//                 (route) => false,
//               );
//             },
//           ),
//         ],
//       ),
//     );
//   }
// }
// main.dart
import 'dart:math';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

/// Allow mouse wheel + trackpad + dragging on web
class AppScrollBehavior extends MaterialScrollBehavior {
  @override
  Set<PointerDeviceKind> get dragDevices => {
    PointerDeviceKind.touch,
    PointerDeviceKind.mouse,
    PointerDeviceKind.stylus,
    PointerDeviceKind.unknown,
  };
}

class PortfolioHome extends StatefulWidget {
  const PortfolioHome({super.key});

  @override
  _PortfolioHomeState createState() => _PortfolioHomeState();
}

class _PortfolioHomeState extends State<PortfolioHome> {
  final ScrollController _scrollController = ScrollController();
  double scrollPos = 0.0;

  // DATA — populated from resume (edit as needed)
  final String name = 'Sufair R F';
  final String title =
      'Flutter Developer • Clean Architecture • Riverpod • Provider';
  final String location = 'Kochi, Kerala, India';
  final String email = 'sufairdev@gmail.com';
  final String phone = '+91 7994949328';
  final List<Map<String, String>> experiences = [
    {
      'title': 'Flutter Developer Intern',
      'company': 'Mediezy Technologies',
      'period': 'June 2025 – Present',
      'desc':
          'Architected and developed 3+ cross-platform mobile applications; collaborated with cross-functional teams of 8+.',
    },
    {
      'title': 'Flutter Developer Intern',
      'company': 'Midhaan Technologies',
      'period': 'March 2025 – June 2025',
      'desc':
          'Integrated Firebase & Laravel API backends; optimized API response times by 35%.',
    },
    {
      'title': 'Flutter Developer Trainee',
      'company': 'Luminar Technolab',
      'period': 'July 2024 – January 2025',
      'desc':
          'Completed intensive Flutter training covering custom animations and plugin development.',
    },
  ];

  final List<String> skills = [
    'Dart',
    'Flutter SDK',
    'Provider',
    'Riverpod',
    'BLoC',
    'Firebase',
    'SQLite',
    'REST APIs',
    'Clean Architecture',
    'Performance Optimization',
  ];

  final List<Map<String, String>> projects = [
    {
      'title': 'Suffix AI — Intelligent Learning Platform',
      'year': '2025',
      'brief':
          'AI-powered learning platform with Gemini API integration and personalized chatbots.',
    },
    {
      'title': 'StocknGrill — Inventory & Sales Management',
      'year': '2025',
      'brief':
          'Inventory solution with dual-database architecture (SQLite + Firestore) and UPI payments.',
    },
    {
      'title': 'Helping Hands — Social Impact Platform',
      'year': '2024',
      'brief':
          'Donation and rentals platform with accessibility and real-time analytics.',
    },
  ];

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      setState(() {
        scrollPos = _scrollController.offset;
      });
    });
  }

  // SIMPLE helper to compute reveal progress for a widget at `offset`
  double revealProgress(double widgetOffset, double widgetHeight) {
    final viewportTop = scrollPos;
    final viewportBottom = scrollPos + (MediaQuery.of(context).size.height);
    final midpoint = widgetOffset + widgetHeight * 0.5;
    final visible = ((midpoint - viewportTop) / (viewportBottom - viewportTop))
        .clamp(0.0, 1.0);
    return visible;
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  // --- Layout ---
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      body: Stack(
        children: [
          // Background gradient + subtle moving shapes
          Positioned.fill(child: AnimatedBackground(scrollPos: scrollPos)),
          // Main content scroll area
          SingleChildScrollView(
            controller: _scrollController,
            child: Column(
              children: [
                SizedBox(height: 40),
                TopNav(name: name),
                SizedBox(height: 24),
                HeroSection(
                  name: name,
                  title: title,
                  location: location,
                  email: email,
                  phone: phone,
                  onContactTap: () {
                    // scroll to bottom (contact)
                    _scrollController.animateTo(
                      _scrollController.position.maxScrollExtent,
                      duration: Duration(milliseconds: 800),
                      curve: Curves.easeInOut,
                    );
                  },
                ),
                SizedBox(height: 48),
                // Narrative timeline
                SizedBox(
                  key: ValueKey('timeline'),
                  width: min(1100, width * 0.95),
                  child: Timeline(
                    experiences: experiences,
                    scrollController: _scrollController,
                  ),
                ),
                SizedBox(height: 48),
                // Skills
                SizedBox(
                  width: min(1100, width * 0.95),
                  child: SkillsSection(skills: skills),
                ),
                SizedBox(height: 48),
                // Projects
                SizedBox(
                  width: min(1100, width * 0.95),
                  child: ProjectsSection(projects: projects),
                ),
                SizedBox(height: 48),
                // Contact
                SizedBox(
                  width: min(900, width * 0.92),
                  child: ContactSection(
                    email: email,
                    phone: phone,
                    location: location,
                    onSubmit: (name, email, message) {
                      // local demo: show snackbar
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            'Thanks $name — contact form submitted (demo).',
                          ),
                        ),
                      );
                    },
                  ),
                ),
                SizedBox(height: 64),
                Footer(),
                SizedBox(height: 32),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Top navigation — minimal
class TopNav extends StatelessWidget {
  final String name;
  const TopNav({super.key, required this.name});
  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width > 900;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Row(
        mainAxisAlignment: isWide
            ? MainAxisAlignment.spaceBetween
            : MainAxisAlignment.center,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 22,
                backgroundColor: Colors.indigoAccent,
                child: Text(
                  name[0],
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              SizedBox(width: 12),
              Text(
                name,
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          if (isWide)
            Row(
              children: [
                NavButton(
                  label: 'Work',
                  onTap: () => scrollToAnchor(context, 'timeline'),
                ),
                SizedBox(width: 12),
                NavButton(
                  label: 'Skills',
                  onTap: () => scrollToAnchor(context, 'skills'),
                ),
                SizedBox(width: 12),
                NavButton(
                  label: 'Projects',
                  onTap: () => scrollToAnchor(context, 'projects'),
                ),
                SizedBox(width: 12),
                ElevatedButton(
                  onPressed: () => scrollToAnchor(context, 'contact'),
                  child: Text('Contact'),
                ),
              ],
            ),
        ],
      ),
    );
  }

  void scrollToAnchor(BuildContext context, String anchor) {
    // Top-level state handles scrolling — use a simple approach: find position by key is omitted.
    // For quick demo we'll scroll to bottom for contact or just do nothing for others.
    if (anchor == 'contact') {
      // Scrollable.ensureVisible(
      //   context.findRenderObject() ?? RenderObjectToWidgetAdapter.,
      //   duration: Duration(milliseconds: 600),
      // );
    }
  }
}

class NavButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  const NavButton({super.key, required this.label, required this.onTap});
  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          child: Text(label, style: TextStyle(color: Colors.white70)),
        ),
      ),
    );
  }
}

// Animated background with subtle parallax shapes
class AnimatedBackground extends StatelessWidget {
  final double scrollPos;
  const AnimatedBackground({super.key, required this.scrollPos});

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    return Stack(
      children: [
        Positioned.fill(
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF071029), Color(0xFF0F1724)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
        ),
        // floating circles parallax
        Positioned(
          left: w * 0.05,
          top: 40 - scrollPos * 0.05,
          child: Opacity(
            opacity: 0.08,
            child: Icon(Icons.bubble_chart, size: 280),
          ),
        ),
        Positioned(
          right: w * 0.03,
          top: 260 - scrollPos * 0.08,
          child: Opacity(opacity: 0.06, child: Icon(Icons.star, size: 240)),
        ),
      ],
    );
  }
}

// HERO
class HeroSection extends StatefulWidget {
  final String name, title, location, email, phone;
  final VoidCallback onContactTap;
  const HeroSection({
    super.key,
    required this.name,
    required this.title,
    required this.location,
    required this.email,
    required this.phone,
    required this.onContactTap,
  });
  @override
  _HeroSectionState createState() => _HeroSectionState();
}

class _HeroSectionState extends State<HeroSection>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _floatAnim;
  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 6),
    )..repeat();
    _floatAnim = Tween<double>(
      begin: -6,
      end: 6,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _buildIntroCard(double width) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: AnimatedContainer(
        duration: Duration(milliseconds: 350),
        padding: EdgeInsets.all(28),
        decoration: BoxDecoration(
          color: Color(0xFF0B1220).withValues(alpha: .6),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: Colors.white.withValues(alpha: .06)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: .45),
              blurRadius: 20,
              offset: Offset(0, 12),
            ),
          ],
        ),
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: width),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.name,
                style: Theme.of(context).textTheme.displayLarge,
              ),
              SizedBox(height: 8),
              Text(widget.title, style: Theme.of(context).textTheme.bodyLarge),
              SizedBox(height: 20),
              Wrap(
                alignment: WrapAlignment.center, // horizontally center children
                runAlignment: WrapAlignment.center, // vertically center rows
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 12,
                runSpacing: 12,
                children: [
                  Chip(
                    avatar: Icon(
                      Icons.location_on,
                      color: Color(0xFF0B1220).withValues(alpha: .6),
                    ),
                    label: Text(
                      widget.location,
                      style: TextStyle(
                        color: Color(0xFF0B1220).withValues(alpha: .6),
                      ),
                    ),
                  ),
                  Chip(
                    avatar: Icon(
                      Icons.email,
                      color: Color(0xFF0B1220).withValues(alpha: .6),
                    ),
                    label: Text(
                      widget.email,
                      style: TextStyle(
                        color: Color(0xFF0B1220).withValues(alpha: .6),
                      ),
                    ),
                  ),
                  Chip(
                    avatar: Icon(
                      Icons.phone,
                      color: Color(0xFF0B1220).withValues(alpha: .6),
                    ),
                    label: Text(
                      widget.phone,
                      style: TextStyle(
                        color: Color(0xFF0B1220).withValues(alpha: .6),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              Row(
                children: [
                  Flexible(
                    child: ElevatedButton.icon(
                      onPressed: widget.onContactTap,
                      icon: Icon(Icons.send),
                      label: Text('Get in touch'),
                    ),
                  ),
                  SizedBox(width: 12),
                  Flexible(
                    child: OutlinedButton.icon(
                      onPressed: () {},
                      icon: Icon(Icons.download_rounded),
                      label: Text('Download Resume'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final width = min(
      1100,
      MediaQuery.of(context).size.width * 0.95,
    ).toDouble();
    final isNarrow = MediaQuery.of(context).size.width < 800;
    return Center(
      child: SizedBox(
        width: width,
        child: isNarrow
            ? Column(
                children: [
                  SizedBox(height: 12),
                  AnimatedBuilder(
                    animation: _floatAnim,
                    builder: (_, __) => Transform.translate(
                      offset: Offset(0, _floatAnim.value),
                      child: _buildIntroCard(width),
                    ),
                  ),
                ],
              )
            : Row(
                children: [
                  Expanded(
                    flex: 6,
                    child: AnimatedBuilder(
                      animation: _floatAnim,
                      builder: (_, __) => Transform.translate(
                        offset: Offset(0, _floatAnim.value),
                        child: _buildIntroCard(width * 0.6),
                      ),
                    ),
                  ),
                  SizedBox(width: 28),
                  Expanded(flex: 4, child: RightShowcase()),
                ],
              ),
      ),
    );
  }
}

// right side showcase: animated device + small stats
class RightShowcase extends StatefulWidget {
  const RightShowcase({super.key});

  @override
  _RightShowcaseState createState() => _RightShowcaseState();
}

class _RightShowcaseState extends State<RightShowcase>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _tilt;
  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 5),
    )..repeat(reverse: true);
    _tilt = Tween<double>(begin: -0.04, end: 0.04).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOutSine),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.basic,
      child: AnimatedBuilder(
        animation: _tilt,
        builder: (_, __) => Transform.rotate(
          angle: _tilt.value,
          child: Container(
            padding: EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.indigo.shade700.withValues(alpha: 0.16),
                  Colors.transparent,
                ],
              ),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: Colors.white.withValues(alpha: 0.04)),
            ),
            child: Column(
              children: [
                // Device mockup
                Container(
                  height: 260,
                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(12),
                    // image: DecorationImage(
                    //   image: NetworkImage(
                    //     'https://via.placeholder.com/420x800.png?text=App+Preview',
                    //   ),
                    //   fit: BoxFit.cover,
                    //   colorFilter: ColorFilter.mode(
                    //     Colors.black.withValues(alpha: 0.18),
                    //     BlendMode.dstATop,
                    //   ),
                    // ),
                  ),
                ),
                SizedBox(height: 14),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _MiniStat(label: 'Apps', value: '3+'),
                    _MiniStat(label: 'Users', value: '1k+'),
                    _MiniStat(label: 'Perf', value: '40%↑'),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _MiniStat extends StatelessWidget {
  final String label;
  final String value;
  const _MiniStat({required this.label, required this.value});
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 4),
        Text(label, style: TextStyle(color: Colors.white60, fontSize: 12)),
      ],
    );
  }
}

// Timeline widget — narrative driven
class Timeline extends StatelessWidget {
  final List<Map<String, String>> experiences;
  final ScrollController scrollController;
  const Timeline({
    super.key,
    required this.experiences,
    required this.scrollController,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: 'Journey so far',
          subtitle: 'A short narrative about how I arrived where I am',
        ),
        SizedBox(height: 18),
        for (int i = 0; i < experiences.length; i++)
          TimelineCard(index: i, data: experiences[i]),
      ],
    );
  }
}

class TimelineCard extends StatefulWidget {
  final int index;
  final Map<String, String> data;
  const TimelineCard({super.key, required this.index, required this.data});

  @override
  _TimelineCardState createState() => _TimelineCardState();
}

class _TimelineCardState extends State<TimelineCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _entrance;
  late Animation<double> _fade;
  @override
  void initState() {
    super.initState();
    _entrance = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 700),
    );
    _fade = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: _entrance, curve: Curves.easeOut));
    // Staggered entrance
    Future.delayed(Duration(milliseconds: 150 * widget.index), () {
      if (mounted) _entrance.forward();
    });
  }

  @override
  void dispose() {
    _entrance.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isLeft = widget.index % 2 == 0;
    return FadeTransition(
      opacity: _fade,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (!isLeft) Expanded(child: SizedBox()),
            SizedBox(
              width: 14,
              child: Column(
                children: [
                  Container(
                    width: 14,
                    height: 14,
                    decoration: BoxDecoration(
                      color: Colors.indigoAccent,
                      shape: BoxShape.circle,
                    ),
                  ),
                  Container(width: 2, height: 120, color: Colors.white10),
                ],
              ),
            ),
            SizedBox(width: 18),
            Expanded(
              flex: 5,
              child: Card(
                color: Color(0xFF071327),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 6,
                child: Padding(
                  padding: const EdgeInsets.all(18.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.data['title'] ?? '',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                      SizedBox(height: 6),
                      Row(
                        children: [
                          Icon(Icons.business, size: 16, color: Colors.white70),
                          SizedBox(width: 6),
                          Flexible(
                            child: Text(
                              widget.data['company'] ?? '',
                              style: TextStyle(color: Colors.white70),
                            ),
                          ),
                          Spacer(),
                          Flexible(
                            child: Text(
                              widget.data['period'] ?? '',
                              style: TextStyle(
                                color: Colors.white38,
                                fontSize: 13,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                      Text(
                        widget.data['desc'] ?? '',
                        style: TextStyle(color: Colors.white60),
                      ),
                      SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        children: [
                          Chip(
                            label: Text('Flutter'),
                            backgroundColor: Colors.indigo.shade700,
                          ),
                          Chip(
                            label: Text('Firebase'),
                            backgroundColor: Colors.indigo.shade700.withValues(
                              alpha: 0.9,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            if (isLeft) Expanded(child: SizedBox()),
          ],
        ),
      ),
    );
  }
}

// Skills section
class SkillsSection extends StatelessWidget {
  final List<String> skills;
  const SkillsSection({super.key, required this.skills});
  @override
  Widget build(BuildContext context) {
    return Column(
      key: ValueKey('skills'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: 'Core Skills',
          subtitle: 'Technologies and strengths I bring',
        ),
        SizedBox(height: 18),
        LayoutBuilder(
          builder: (context, constraints) {
            // Calculate number of columns based on available width
            int crossAxisCount = (constraints.maxWidth / 150)
                .floor(); // 220 = skill card width
            if (crossAxisCount < 1) crossAxisCount = 1;

            return GridView.count(
              crossAxisCount: crossAxisCount,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: skills
                  .map(
                    (s) => MouseRegion(
                      cursor: SystemMouseCursors.click,
                      child: AnimatedSkillCard(skill: s),
                    ),
                  )
                  .toList(),
            );
          },
        ),
      ],
    );
  }
}

class AnimatedSkillCard extends StatefulWidget {
  final String skill;
  const AnimatedSkillCard({super.key, required this.skill});
  @override
  _AnimatedSkillCardState createState() => _AnimatedSkillCardState();
}

class _AnimatedSkillCardState extends State<AnimatedSkillCard>
    with SingleTickerProviderStateMixin {
  bool hovering = false;
  @override
  Widget build(BuildContext context) {
    final width = 220.0;
    return GestureDetector(
      onTap: () {},
      child: MouseRegion(
        onEnter: (_) => setState(() => hovering = true),
        onExit: (_) => setState(() => hovering = false),
        child: AnimatedContainer(
          duration: Duration(milliseconds: 260),
          width: width,
          padding: EdgeInsets.symmetric(horizontal: 14, vertical: 18),
          decoration: BoxDecoration(
            color: hovering
                ? Colors.indigo.shade700.withValues(alpha: 0.22)
                : Color(0xFF071327),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.white10),
            boxShadow: hovering
                ? [
                    BoxShadow(
                      color: Colors.indigo.withValues(alpha: 0.06),
                      blurRadius: 18,
                      offset: Offset(0, 12),
                    ),
                  ]
                : [],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.skill,
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: 8),
              AnimatedContainer(
                duration: Duration(milliseconds: 900),
                height: 8,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white12,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: FractionallySizedBox(
                  alignment: Alignment.centerLeft,
                  widthFactor: hovering
                      ? 0.92
                      : 0.6 - (widget.skill.length % 4) * 0.08,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.indigoAccent,
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 8),
              Text(
                hovering ? 'Expert' : 'Proficient',
                style: TextStyle(color: Colors.white54, fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Projects section
class ProjectsSection extends StatelessWidget {
  final List<Map<String, String>> projects;
  const ProjectsSection({super.key, required this.projects});
  @override
  Widget build(BuildContext context) {
    return Column(
      key: ValueKey('projects'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: 'Selected Projects',
          subtitle: 'Work I’m proud of',
        ),
        SizedBox(height: 18),
        Wrap(
          spacing: 14,
          runSpacing: 14,
          children: projects.map((p) => ProjectCard(data: p)).toList(),
        ),
      ],
    );
  }
}

class ProjectCard extends StatefulWidget {
  final Map<String, String> data;
  const ProjectCard({super.key, required this.data});
  @override
  _ProjectCardState createState() => _ProjectCardState();
}

class _ProjectCardState extends State<ProjectCard> {
  bool hover = false;
  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => hover = true),
      onExit: (_) => setState(() => hover = false),
      child: AnimatedContainer(
        duration: Duration(milliseconds: 260),
        width: 320,
        height: 200,
        decoration: BoxDecoration(
          color: Color(0xFF071327),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.white10),
          boxShadow: hover
              ? [
                  BoxShadow(
                    color: Colors.indigoAccent.withValues(alpha: 0.06),
                    blurRadius: 18,
                    offset: Offset(0, 12),
                  ),
                ]
              : [],
        ),
        child: Stack(
          children: [
            // Placeholder image
            // Positioned.fill(
            //   child: Opacity(
            //     opacity: 0.06,
            //     child: Image.network(
            //       '',//
            //       fit: BoxFit.cover,
            //     ),
            //   ),
            // ),
            Padding(
              padding: const EdgeInsets.all(14.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.data['title'] ?? '',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    widget.data['brief'] ?? '',
                    style: TextStyle(color: Colors.white70, fontSize: 13),
                  ),
                  Spacer(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        widget.data['year'] ?? '',
                        style: TextStyle(color: Colors.white38),
                      ),
                      ElevatedButton.icon(
                        onPressed: () {},
                        icon: Icon(Icons.open_in_new, size: 16),
                        label: Text('View'),
                        style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 8,
                          ),
                          minimumSize: Size(10, 30),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Contact section
class ContactSection extends StatefulWidget {
  final String email, phone, location;
  final void Function(String name, String email, String message) onSubmit;
  const ContactSection({
    super.key,
    required this.email,
    required this.phone,
    required this.location,
    required this.onSubmit,
  });
  @override
  _ContactSectionState createState() => _ContactSectionState();
}

class _ContactSectionState extends State<ContactSection> {
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _message = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _message.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      key: ValueKey('contact'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: 'Let\'s talk',
          subtitle: 'Available for internships & roles — open to collaboration',
        ),
        SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: Container(
                padding: EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Color(0xFF071327),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.location,
                      style: TextStyle(color: Colors.white70),
                    ),
                    SizedBox(height: 6),
                    Text(widget.email, style: TextStyle(color: Colors.white70)),
                    SizedBox(height: 6),
                    Text(widget.phone, style: TextStyle(color: Colors.white70)),
                    SizedBox(height: 12),
                    Row(
                      children: [
                        ElevatedButton(
                          onPressed: () {},
                          child: Text('LinkedIn'),
                        ),
                        SizedBox(width: 12),

                        OutlinedButton(onPressed: () {}, child: Text('GitHub')),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(width: 18),
            Expanded(
              child: Container(
                padding: EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Color(0xFF071327),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    TextField(
                      controller: _name,
                      decoration: InputDecoration(
                        hintText: 'Your name',
                        filled: true,
                        fillColor: Colors.white12,
                        border: InputBorder.none,
                      ),
                    ),
                    SizedBox(height: 8),
                    TextField(
                      controller: _email,
                      decoration: InputDecoration(
                        hintText: 'Your email',
                        filled: true,
                        fillColor: Colors.white12,
                        border: InputBorder.none,
                      ),
                    ),
                    SizedBox(height: 8),
                    TextField(
                      controller: _message,
                      maxLines: 5,
                      decoration: InputDecoration(
                        hintText: 'Message',
                        filled: true,
                        fillColor: Colors.white12,
                        border: InputBorder.none,
                      ),
                    ),
                    SizedBox(height: 8),
                    ElevatedButton(
                      onPressed: () {
                        widget.onSubmit(_name.text, _email.text, _message.text);
                      },
                      child: Text('Send'),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

// Section header with subtle underline
class SectionHeader extends StatelessWidget {
  final String title, subtitle;
  const SectionHeader({super.key, required this.title, required this.subtitle});
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: Theme.of(context).textTheme.displayMedium),
        SizedBox(height: 6),
        Text(subtitle, style: Theme.of(context).textTheme.bodyText1),
      ],
    );
  }
}

extension on TextTheme {
  TextStyle? get bodyText1 => null;
}

// Footer
class Footer extends StatelessWidget {
  const Footer({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Divider(color: Colors.white10),
        SizedBox(height: 12),
        Text(
          'Designed & built by Sufair RF • © ${DateTime.now().year}',
          style: TextStyle(color: Colors.white30),
        ),
      ],
    );
  }
}
