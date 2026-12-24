// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'object_copy_override_provider_default_tags.dart';

class const ObjectCopyOverrideProvider({
  /// Configuration block to override the provider `defaultTags` configuration block. See `defaultTags` Block below.
  final pulumi.Input<ObjectCopyOverrideProviderDefaultTags?>? defaultTags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultTags':
          ?pulumi.Input.mapOptionalInputValue<
            ObjectCopyOverrideProviderDefaultTags,
            Map<String, dynamic>
          >(defaultTags, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultTags: pulumi.decodeOptionalObjectInput(
        map['defaultTags'],
        ObjectCopyOverrideProviderDefaultTags.fromMap,
      ),
    );
  }
}
