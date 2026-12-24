// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetCoreNetworkPolicyDocumentAttachmentPolicyAction({
  /// Name of the network function group to attach to the attachment policy.
  final pulumi.Input<String?>? addToNetworkFunctionGroup,

  /// Method that defines how a segment is mapped. Values can be `constant` or `tag`. `constant` statically defines the segment to associate the attachment to. `tag` uses the value of a tag to dynamically try to map to a segment.
  final pulumi.Input<String?>? associationMethod,

  /// Whether this mapping should override the segment value for `requireAttachmentAcceptance`. You can only set this to `true`, indicating that this setting applies only to segments that have `requireAttachmentAcceptance` set to `false`. If the segment already has the default `requireAttachmentAcceptance`, you can set this to inherit segment’s acceptance value.
  final pulumi.Input<bool?>? requireAcceptance,
  final pulumi.Input<String?>? segment,

  /// Maps the attachment to the value of a known key. This is used with the `associationMethod` is `tag`. For example a `tag` of `stage = “test”`, will map to a segment named `test`. The value must exactly match the name of a segment. This allows you to have many segments, but use only a single rule without having to define multiple nearly identical conditions. This prevents creating many similar conditions that all use the same keys to map to segments.
  final pulumi.Input<String?>? tagValueOfKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addToNetworkFunctionGroup': ?addToNetworkFunctionGroup,
      'associationMethod': ?associationMethod,
      'requireAcceptance': ?requireAcceptance,
      'segment': ?segment,
      'tagValueOfKey': ?tagValueOfKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addToNetworkFunctionGroup: pulumi.decodeOptionalInput(
        map['addToNetworkFunctionGroup'],
        pulumi.decodeString,
      ),
      associationMethod: pulumi.decodeOptionalInput(
        map['associationMethod'],
        pulumi.decodeString,
      ),
      requireAcceptance: pulumi.decodeOptionalInput(
        map['requireAcceptance'],
        pulumi.decodeBool,
      ),
      segment: pulumi.decodeOptionalInput(map['segment'], pulumi.decodeString),
      tagValueOfKey: pulumi.decodeOptionalInput(
        map['tagValueOfKey'],
        pulumi.decodeString,
      ),
    );
  }
}
