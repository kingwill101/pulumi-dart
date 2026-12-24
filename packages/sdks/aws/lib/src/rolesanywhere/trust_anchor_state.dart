// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'trust_anchor_notification_setting.dart';
import 'trust_anchor_source.dart';

/// Input properties used for looking up and filtering TrustAnchor resources.
class const TrustAnchorState({
  /// ARN of the Trust Anchor
  final pulumi.Input<String?>? arn,

  /// Whether or not the Trust Anchor should be enabled.
  final pulumi.Input<bool?>? enabled,

  /// The name of the Trust Anchor.
  final pulumi.Input<String?>? name,
  final pulumi.Input<List<TrustAnchorNotificationSetting>?>?
  notificationSettings,

  /// The source of trust, documented below
  final pulumi.Input<TrustAnchorSource?>? source,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'enabled': ?enabled,
      'name': ?name,
      'notificationSettings':
          ?pulumi.Input.mapOptionalInputValue<
            List<TrustAnchorNotificationSetting>,
            List<Map<String, dynamic>>
          >(
            notificationSettings,
            (value) =>
                pulumi.Input.encodeList<
                  TrustAnchorNotificationSetting,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'source':
          ?pulumi.Input.mapOptionalInputValue<
            TrustAnchorSource,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      notificationSettings: pulumi.decodeOptionalInput(
        map['notificationSettings'],
        (value) => pulumi.decodeObjectList(
          value,
          TrustAnchorNotificationSetting.fromMap,
        ),
      ),
      source: pulumi.decodeOptionalObjectInput(
        map['source'],
        TrustAnchorSource.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
