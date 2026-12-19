
  Future<int> submitStory(
    Session session,
    int placeId,
    String title,
    String content,
    String source,
  ) async {
    final place = await Place.db.findById(session, placeId);

    if (place == null) {
      throw Exception('Place not found');
    }

    final story = await Story.db.insertRow(
      session,
      Story(
        placeId: placeId,
        title: title,
        content: content,
        source: source,
        isApproved: false,
      ),
    );

    return story.id!;
  }
