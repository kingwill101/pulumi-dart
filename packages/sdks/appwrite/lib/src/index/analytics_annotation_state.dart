import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering AnalyticsAnnotation resources.
class const AnalyticsAnnotationState({
  /// The annotation ID. Generated when not set. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? analyticsAnnotationId,

  /// The annotation text, up to 512 characters. It must not be blank; surrounding whitespace is kept as written.
  final pulumi.Input<String?>? content,

  /// The annotation creation timestamp in ISO 8601 format.
  final pulumi.Input<String?>? createdAt,

  /// The point in time the annotation marks, as an RFC 3339 timestamp such as `2026-11-01T10:00:00Z`. It may be in the past or the future.
  final pulumi.Input<String?>? date,

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectId,

  /// The ID of the analytics property the annotation belongs to. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? propertyId,

  /// The annotation last update timestamp in ISO 8601 format.
  final pulumi.Input<String?>? updatedAt,

  /// The ID of the console user who created the annotation. Empty for one created with an API key, as this resource creates them.
  final pulumi.Input<String?>? userId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'analyticsAnnotationId': ?analyticsAnnotationId,
      'content': ?content,
      'createdAt': ?createdAt,
      'date': ?date,
      'projectId': ?projectId,
      'propertyId': ?propertyId,
      'updatedAt': ?updatedAt,
      'userId': ?userId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      analyticsAnnotationId: pulumi.decodeOptionalInput(
        map['analyticsAnnotationId'],
        pulumi.decodeString,
      ),
      content: pulumi.decodeOptionalInput(map['content'], pulumi.decodeString),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      date: pulumi.decodeOptionalInput(map['date'], pulumi.decodeString),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      propertyId: pulumi.decodeOptionalInput(
        map['propertyId'],
        pulumi.decodeString,
      ),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
      userId: pulumi.decodeOptionalInput(map['userId'], pulumi.decodeString),
    );
  }
}
