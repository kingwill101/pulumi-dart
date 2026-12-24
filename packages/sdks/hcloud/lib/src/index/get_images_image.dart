// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetImagesImage({
  /// CPU architecture compatible with the Image.
  required final pulumi.Input<String> architecture,

  /// Point in time when the Image was created (in RFC3339 format).
  required final pulumi.Input<String> created,

  /// Point in time when the Image was marked as deprecated (in RFC3339 format).
  required final pulumi.Input<String> deprecated,

  /// Date of the Image deprecation announcement.
  required final pulumi.Input<String> deprecationAnnounced,

  /// Description of the Image.
  required final pulumi.Input<String> description,

  /// ID of the Image.
  required final pulumi.Input<int> id,

  /// Whether the Image is deprecated.
  required final pulumi.Input<bool> isDeprecated,

  /// User-defined [labels](https://docs.hetzner.cloud/reference/cloud#labels) (key-value pairs) for the resource.
  required final pulumi.Input<Map<String, String>> labels,

  /// Name of the Image, only present when the type is `system`.
  required final pulumi.Input<String> name,

  /// Flavor of the operating system contained in the Image.
  required final pulumi.Input<String> osFlavor,

  /// Version of the operating system contained in the Image.
  required final pulumi.Input<String> osVersion,

  /// Whether the Image is optimized for a rapid deployment.
  required final pulumi.Input<bool> rapidDeploy,

  /// Type of the Image, for example `system`, `backup` or `snapshot`.
  required final pulumi.Input<String> type,

  /// Date of the Image removal. After this date, the Image cannot be used anymore.
  required final pulumi.Input<String> unavailableAfter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'architecture': architecture,
      'created': created,
      'deprecated': deprecated,
      'deprecationAnnounced': deprecationAnnounced,
      'description': description,
      'id': id,
      'isDeprecated': isDeprecated,
      'labels': labels,
      'name': name,
      'osFlavor': osFlavor,
      'osVersion': osVersion,
      'rapidDeploy': rapidDeploy,
      'type': type,
      'unavailableAfter': unavailableAfter,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      architecture: pulumi.decodeInput(
        map['architecture'],
        pulumi.decodeString,
      ),
      created: pulumi.decodeInput(map['created'], pulumi.decodeString),
      deprecated: pulumi.decodeInput(map['deprecated'], pulumi.decodeString),
      deprecationAnnounced: pulumi.decodeInput(
        map['deprecationAnnounced'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeInt),
      isDeprecated: pulumi.decodeInput(map['isDeprecated'], pulumi.decodeBool),
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      osFlavor: pulumi.decodeInput(map['osFlavor'], pulumi.decodeString),
      osVersion: pulumi.decodeInput(map['osVersion'], pulumi.decodeString),
      rapidDeploy: pulumi.decodeInput(map['rapidDeploy'], pulumi.decodeBool),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      unavailableAfter: pulumi.decodeInput(
        map['unavailableAfter'],
        pulumi.decodeString,
      ),
    );
  }
}
