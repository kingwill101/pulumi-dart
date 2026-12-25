import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering AnalyticsProperty resources.
class const AnalyticsPropertyState({
  /// The origins allowed to send events. Defaults to `["*"]`, which allows all.
  final pulumi.Input<List<String>?>? allowedOrigins,

  /// The property ID, which clients name when they send an event. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? analyticsPropertyId,

  /// The property creation timestamp in ISO 8601 format.
  final pulumi.Input<String?>? createdAt,

  /// The primary domain to track, such as `example.com`. Mobile and agent properties can leave it empty. Defaults to empty.
  final pulumi.Input<String?>? domain,

  /// Whether the property accepts events. Events sent to a disabled property are rejected as not found. Defaults to true.
  final pulumi.Input<bool?>? enabled,

  /// Whether events sent from a client session record the signed-in user's ID, so traffic can be counted by user. Defaults to false.
  final pulumi.Input<bool?>? identifyUsers,

  /// The property name.
  final pulumi.Input<String?>? name,

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectId,

  /// The kind of product the property tracks: `web`, `mobile` or `agent`. It only changes which panels the console shows; every type accepts the same events. Defaults to `web`.
  final pulumi.Input<String?>? type,

  /// The property last update timestamp in ISO 8601 format.
  final pulumi.Input<String?>? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedOrigins': ?allowedOrigins,
      'analyticsPropertyId': ?analyticsPropertyId,
      'createdAt': ?createdAt,
      'domain': ?domain,
      'enabled': ?enabled,
      'identifyUsers': ?identifyUsers,
      'name': ?name,
      'projectId': ?projectId,
      'type': ?type,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedOrigins: pulumi.decodeOptionalInput(
        map['allowedOrigins'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      analyticsPropertyId: pulumi.decodeOptionalInput(
        map['analyticsPropertyId'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      domain: pulumi.decodeOptionalInput(map['domain'], pulumi.decodeString),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      identifyUsers: pulumi.decodeOptionalInput(
        map['identifyUsers'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
    );
  }
}
