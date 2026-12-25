import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_analytics_annotation_analytics_annotation_args_doc}
/// The set of arguments for AnalyticsAnnotation.
/// {@endtemplate}
/// {@macro pulumi_index_analytics_annotation_analytics_annotation_args_doc}
class const AnalyticsAnnotationArgs({
  /// The annotation ID. Generated when not set. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? analyticsAnnotationId,

  /// The annotation text, up to 512 characters. It must not be blank; surrounding whitespace is kept as written.
  required final pulumi.Input<String> content,

  /// The point in time the annotation marks, as an RFC 3339 timestamp such as `2026-11-01T10:00:00Z`. It may be in the past or the future.
  required final pulumi.Input<String> date,

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectId,

  /// The ID of the analytics property the annotation belongs to. Changing this forces a new resource to be created.
  required final pulumi.Input<String> propertyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'analyticsAnnotationId': ?analyticsAnnotationId,
      'content': content,
      'date': date,
      'projectId': ?projectId,
      'propertyId': propertyId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      analyticsAnnotationId: pulumi.decodeOptionalInput(
        map['analyticsAnnotationId'],
        pulumi.decodeString,
      ),
      content: pulumi.decodeInput(map['content'], pulumi.decodeString),
      date: pulumi.decodeInput(map['date'], pulumi.decodeString),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      propertyId: pulumi.decodeInput(map['propertyId'], pulumi.decodeString),
    );
  }
}
