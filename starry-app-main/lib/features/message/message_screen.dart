import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:starry_app/core/components/component_avatar_user.dart';
import 'package:starry_app/app/ui/student/shell/drawer.dart';
import 'package:starry_app/core/utils/text.dart';

class MessageScreen extends StatefulWidget {
  const MessageScreen({super.key, required this.state});

  final GoRouterState state;

  @override
  State<MessageScreen> createState() => _MessageScreenState();
}

class _MessageScreenState extends State<MessageScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    _tabController = TabController(length: 4, vsync: this);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        shape: const CircleBorder(),
        onPressed: () {},
        child: const Icon(Icons.add_rounded, color: Colors.white),
      ),
      drawer: MainDrawerStudent(currentRoute: widget.state.matchedLocation),
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) => [
          SliverAppBar(
            pinned: true,
            backgroundColor: Colors.white,
            elevation: 0,
            leading: const SizedBox.shrink(),
            leadingWidth: 0,
            title: Container(
              height: 40,
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  // Menu icon inside the search bar
                  IconButton(
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                    icon: const Icon(Icons.menu_rounded, color: Colors.black54),
                    onPressed: () => Scaffold.of(context).openDrawer(),
                  ),
                  const SizedBox(width: 8),

                  // Search input
                  const Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'Search messages...',
                        border: InputBorder.none,
                        isDense: true,
                        contentPadding: EdgeInsets.symmetric(vertical: 10),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            surfaceTintColor: Colors.transparent,

            bottom: TabBar(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              dividerHeight: 0.5,
              dividerColor: const Color.fromARGB(255, 189, 189, 189),
              controller: _tabController,
              indicatorColor: Colors.blue,
              indicatorWeight: 2,

              indicatorPadding: const EdgeInsetsGeometry.symmetric(horizontal: 2),
              tabs: [
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 8.0),
                  child: LabelTextUtil(text: 'Inbox'),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 8.0),
                  child: LabelTextUtil(text: 'Outbox'),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 8.0),
                  child: LabelTextUtil(text: 'Draft'),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 8.0),
                  child: LabelTextUtil(text: 'Sent'),
                ),
              ],
            ),
          ),
          // SliverToBoxAdapter(child: SizedBox(height: 20)),
        ],
        body: TabBarView(
          controller: _tabController,
          children: [
            const InboxMessages(),
            const OutboxMessages(),
            const DraftMessages(),
            const SentMessages(),
          ],
        ),
      ),
    );
  }
}

class InboxMessages extends StatefulWidget {
  const InboxMessages({super.key});

  @override
  State<InboxMessages> createState() => _InboxMessagesState();
}

class _InboxMessagesState extends State<InboxMessages> {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      addAutomaticKeepAlives: true,
      itemCount: 20,
      itemBuilder: (context, index) => const MessageLayout(),
    );
  }
}

class OutboxMessages extends StatefulWidget {
  const OutboxMessages({super.key});

  @override
  State<OutboxMessages> createState() => _OutboxMessagesState();
}

class _OutboxMessagesState extends State<OutboxMessages> {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 10,
      addAutomaticKeepAlives: true,
      itemBuilder: (context, index) => const MessageLayout(),
    );
  }
}

class DraftMessages extends StatefulWidget {
  const DraftMessages({super.key});

  @override
  State<DraftMessages> createState() => _DraftMessagesState();
}

class _DraftMessagesState extends State<DraftMessages> {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: false,
      addAutomaticKeepAlives: true,
      itemCount: 3,
      itemBuilder: (context, index) => const MessageLayout(),
    );
  }
}

class SentMessages extends StatefulWidget {
  const SentMessages({super.key});

  @override
  State<SentMessages> createState() => _SentMessagesState();
}

class _SentMessagesState extends State<SentMessages> {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      addAutomaticKeepAlives: true,
      itemCount: 10,
      itemBuilder: (context, index) => const MessageLayout(),
    );
  }
}

class MessageLayout extends StatelessWidget {
  const MessageLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
      child: InkWell(
        onTap: () {},
        child: const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ComponentAvatarUser(),
              SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        TitleTextUtil(
                          text: 'Aldrin Pasno',
                          size: TitleSize.medium,
                          fontWeight: FontWeight.w600,
                        ),

                        BodyTextUtil(
                          text: 'December 5',
                          size: BodySize.small,
                          textColor: Colors.grey,
                        ),
                      ],
                    ),
                    SizedBox(height: 4),
                    BodyTextUtil(
                      text:
                          'Lorem ipsum dolor sit amet, consectetur adipisicing elit. Similique inventore voluptatum voluptatem odio commodi dolorem quae necessitatibus fugiat aspernatur reprehenderit. Illum!',
                      overflow: TextOverflow.clip,
                      textColor: Color.fromARGB(255, 140, 140, 140),
                      size: BodySize.medium,
                      maxLines: 2,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
