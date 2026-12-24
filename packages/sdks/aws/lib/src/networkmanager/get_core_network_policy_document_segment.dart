// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetCoreNetworkPolicyDocumentSegment({
  /// List of strings of segment names that explicitly allows only routes from the segments that are listed in the array. Use the `allowFilter` setting if a segment has a well-defined group of other segments that connectivity should be restricted to. It is applied after routes have been shared in `segmentActions`. If a segment is listed in `allowFilter`, attachments between the two segments will have routes if they are also shared in the segment-actions area. For example, you might have a segment named "video-producer" that should only ever share routes with a "video-distributor" segment, no matter how many other share statements are created.
  final pulumi.Input<List<String>?>? allowFilters,

  /// Array of segments that disallows routes from the segments listed in the array. It is applied only after routes have been shared in `segmentActions`. If a segment is listed in the `denyFilter`, attachments between the two segments will never have routes shared across them. For example, you might have a "financial" payment segment that should never share routes with a "development" segment, regardless of how many other share statements are created. Adding the payments segment to the deny-filter parameter prevents any shared routes from being created with other segments.
  final pulumi.Input<List<String>?>? denyFilters,

  /// User-defined string describing the segment.
  final pulumi.Input<String?>? description,

  /// List of strings of AWS Region names. Allows you to define a more restrictive set of Regions for a segment. The edge location must be a subset of the locations that are defined for `edgeLocations` in the `coreNetworkConfiguration`.
  final pulumi.Input<List<String>?>? edgeLocations,

  /// Whether attachments on the same segment can communicate with each other. If set to `true`, the only routes available will be either shared routes through the share actions, which are attachments in other segments, or static routes. The default value is `false`. For example, you might have a segment dedicated to "development" that should never allow VPCs to talk to each other, even if they’re on the same segment. In this example, you would keep the default parameter of `false`.
  final pulumi.Input<bool?>? isolateAttachments,

  /// Unique name for a segment. The name is a string used in other parts of the policy document, as well as in the console for metrics and other reference points. Valid characters are a–z, and 0–9.
  required final pulumi.Input<String> name,

  /// Whether attachment requests are automatically approved or require acceptance. The default is `true`, indicating that attachment requests require acceptance. For example, you might use this setting to allow a "sandbox" segment to allow any attachment request so that a core network or attachment administrator does not need to review and approve attachment requests. In this example, `requireAttachmentAcceptance` is set to `false`.
  final pulumi.Input<bool?>? requireAttachmentAcceptance,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowFilters': ?allowFilters,
      'denyFilters': ?denyFilters,
      'description': ?description,
      'edgeLocations': ?edgeLocations,
      'isolateAttachments': ?isolateAttachments,
      'name': name,
      'requireAttachmentAcceptance': ?requireAttachmentAcceptance,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowFilters: pulumi.decodeOptionalInput(
        map['allowFilters'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      denyFilters: pulumi.decodeOptionalInput(
        map['denyFilters'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      edgeLocations: pulumi.decodeOptionalInput(
        map['edgeLocations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      isolateAttachments: pulumi.decodeOptionalInput(
        map['isolateAttachments'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      requireAttachmentAcceptance: pulumi.decodeOptionalInput(
        map['requireAttachmentAcceptance'],
        pulumi.decodeBool,
      ),
    );
  }
}
