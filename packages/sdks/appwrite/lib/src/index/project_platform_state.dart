import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ProjectPlatform resources.
class const ProjectPlatformState({
  /// The Android application ID, such as com.example.app. Required for android platforms and not accepted for other types. At most 255 characters.
  final pulumi.Input<String?>? applicationId,

  /// The Apple bundle identifier, such as com.example.app. Required for apple platforms and not accepted for other types. At most 255 characters.
  final pulumi.Input<String?>? bundleIdentifier,

  /// The platform creation timestamp in ISO 8601 format.
  final pulumi.Input<String?>? createdAt,

  /// The host name the web app is served from, such as app.example.com, without a scheme, port or path. A leading wildcard such as *.example.com allows every subdomain, though not example.com itself. Required for web platforms and not accepted for other types. At most 253 characters.
  final pulumi.Input<String?>? hostname,

  /// The platform name. At most 128 characters.
  final pulumi.Input<String?>? name,

  /// The Windows package identifier name. Required for windows platforms and not accepted for other types. At most 255 characters.
  final pulumi.Input<String?>? packageIdentifierName,

  /// The Linux package name. Required for linux platforms and not accepted for other types. At most 255 characters.
  final pulumi.Input<String?>? packageName,

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectId,

  /// The platform ID. Generated when not set. Platform IDs are unique across the whole Appwrite instance, not only the project, so a custom ID another project uses is rejected. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectPlatformId,

  /// The platform type: web, android, apple, linux, windows. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? type,

  /// The platform last update timestamp in ISO 8601 format.
  final pulumi.Input<String?>? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationId': ?applicationId,
      'bundleIdentifier': ?bundleIdentifier,
      'createdAt': ?createdAt,
      'hostname': ?hostname,
      'name': ?name,
      'packageIdentifierName': ?packageIdentifierName,
      'packageName': ?packageName,
      'projectId': ?projectId,
      'projectPlatformId': ?projectPlatformId,
      'type': ?type,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationId: pulumi.decodeOptionalInput(
        map['applicationId'],
        pulumi.decodeString,
      ),
      bundleIdentifier: pulumi.decodeOptionalInput(
        map['bundleIdentifier'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      hostname: pulumi.decodeOptionalInput(
        map['hostname'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      packageIdentifierName: pulumi.decodeOptionalInput(
        map['packageIdentifierName'],
        pulumi.decodeString,
      ),
      packageName: pulumi.decodeOptionalInput(
        map['packageName'],
        pulumi.decodeString,
      ),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      projectPlatformId: pulumi.decodeOptionalInput(
        map['projectPlatformId'],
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
