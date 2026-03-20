class ReviewRequest {
  final String id;
  final String name;
  final String review;

  const ReviewRequest({
    required this.id,
    required this.name,
    required this.review,
  });

  Map<String, dynamic> toJson() => {'id': id, 'name': name, 'review': review};
}
