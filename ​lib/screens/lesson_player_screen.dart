// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import '../models/lesson_item.dart';
import '../registry/lesson_registry.dart';

class CategoryLessonsScreen extends StatelessWidget {
  final LessonCategoryInfo category;
  final bool useHindi;

  const CategoryLessonsScreen({
    super.key,
    required this.category,
    required this.useHindi,
  });

  @override
  Widget build(BuildContext context) {
    final List<LessonItem> lessons = LessonRegistry.getLessons(category.key);

    return Scaffold(
      appBar: AppBar(
        title: Text(useHindi ? category.titleHindi : category.titleEnglish),
      ),
      body: lessons.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  useHindi
                      ? 'इस भाग में लेसन अभी जोड़े जाने हैं।'
                      : 'Lessons for this section will be added shortly.',
                  textAlign: TextAlign.center,
                ),
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: lessons.length,
              separatorBuilder: (BuildContext context, int index) =>
                  const SizedBox(height: 10),
              itemBuilder: (BuildContext context, int index) {
                final LessonItem item = lessons[index];
                final String? arabic = item.arabic;

                return Card(
                  child: ListTile(
                    leading: CircleAvatar(
                      child: Text('${index + 1}'),
                    ),
                    title: Text(
                      useHindi ? item.titleHindi : item.titleEnglish,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: (arabic != null && arabic.isNotEmpty)
                        ? Text(
                            arabic,
                            textDirection: TextDirection.rtl,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          )
                        : null,
                    trailing: const Icon(Icons.play_circle_outline),
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => LessonPlayerScreen(
                            lessons: lessons,
                            initialIndex: index,
                            useHindi: useHindi,
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
    );
  }
}

class LessonPlayerScreen extends StatefulWidget {
  final List<LessonItem> lessons;
  final int initialIndex;
  final bool useHindi;

  const LessonPlayerScreen({
    super.key,
    required this.lessons,
    required this.initialIndex,
    required this.useHindi,
  });

  @override
  State<LessonPlayerScreen> createState() => _LessonPlayerScreenState();
}

class _LessonPlayerScreenState extends State<LessonPlayerScreen> {
  late int _currentIndex;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
  }

  LessonItem get _currentItem => widget.lessons[_currentIndex];

  void _goTo(int newIndex) {
    if (newIndex < 0 || newIndex >= widget.lessons.length) return;
    setState(() {
      _currentIndex = newIndex;
    });
  }

  @override
  Widget build(BuildContext context) {
    final LessonItem item = _currentItem;
    final String? arabic = item.arabic;
    final String? readingText =
        widget.useHindi ? item.hindiReading : item.englishReading;
    final String? translationText =
        widget.useHindi ? item.translationHindi : item.translationEnglish;
    final String? ruleNoteText =
        widget.useHindi ? item.ruleNoteHindi : item.ruleNoteEnglish;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.useHindi ? item.titleHindi : item.titleEnglish),
        actions: <Widget>[
          Center(
            child: Padding(
              padding: const EdgeInsets.only(right: 14),
              child: Text(
                '${_currentIndex + 1}/${widget.lessons.length}',
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            if (arabic != null && arabic.isNotEmpty)
              Card(
                elevation: 2,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 28,
                  ),
                  child: Directionality(
                    textDirection: TextDirection.rtl,
                    child: Text(
                      arabic,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                            fontSize: 32,
                            height: 1.7,
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ),
                ),
              ),
            if (readingText != null && readingText.isNotEmpty) ...<Widget>[
              const SizedBox(height: 14),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        widget.useHindi ? 'उच्चारण' : 'Pronunciation',
                        style: Theme.of(context).textTheme.labelLarge,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        readingText,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ],
                  ),
                ),
              ),
            ],
            if (translationText != null && translationText.isNotEmpty) ...<Widget>[
              const SizedBox(height: 14),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        widget.useHindi ? 'तर्जुमा / अर्थ' : 'Translation / Meaning',
                        style: Theme.of(context).textTheme.labelLarge,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        translationText,
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                    ],
                  ),
                ),
              ),
            ],
            if (ruleNoteText != null && ruleNoteText.isNotEmpty) ...<Widget>[
              const SizedBox(height: 14),
              Card(
                color: Theme.of(context).colorScheme.secondaryContainer,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        widget.useHindi ? 'क़ायदा / नियम' : 'Rule / Note',
                        style: Theme.of(context).textTheme.labelLarge,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        ruleNoteText,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              OutlinedButton.icon(
                onPressed:
                    _currentIndex > 0 ? () => _goTo(_currentIndex - 1) : null,
                icon: const Icon(Icons.arrow_back),
                label: Text(widget.useHindi ? 'पिछला' : 'Previous'),
              ),
              FilledButton.icon(
                onPressed: _currentIndex < widget.lessons.length - 1
                    ? () => _goTo(_currentIndex + 1)
                    : null,
                icon: const Icon(Icons.arrow_forward),
                label: Text(widget.useHindi ? 'अगला' : 'Next'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
