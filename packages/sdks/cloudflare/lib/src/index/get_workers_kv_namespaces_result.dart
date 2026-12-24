// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetWorkersKvNamespacesResult({
  /// ID of the Workers KV namespace.
  required final pulumi.Input<String> id,

  /// Specify the jurisdiction to restrict the KV namespace to durably store data within. Can only be set at namespace creation time.
  /// Available values: "eu", "fedramp", "us".
  required final pulumi.Input<String> jurisdiction,

  /// The mode of the Workers KV namespace. Specify `instant` when creating a namespace to create a KV Instant namespace. Omit this field when creating a namespace to create a classic namespace. Currently, `instant` is the only supported explicit value.
  /// Available values: "instant".
  required final pulumi.Input<String> mode,

  /// True if keys written on the URL will be URL-decoded before storing. For example, if set to "true", a key written on the URL as "%3F" will be stored as "?".
  required final pulumi.Input<bool> supportsUrlEncoding,

  /// Human-readable string name for a Workers KV namespace.
  required final pulumi.Input<String> title,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'jurisdiction': jurisdiction,
      'mode': mode,
      'supportsUrlEncoding': supportsUrlEncoding,
      'title': title,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      jurisdiction: pulumi.decodeInput(
        map['jurisdiction'],
        pulumi.decodeString,
      ),
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
      supportsUrlEncoding: pulumi.decodeInput(
        map['supportsUrlEncoding'],
        pulumi.decodeBool,
      ),
      title: pulumi.decodeInput(map['title'], pulumi.decodeString),
    );
  }
}
