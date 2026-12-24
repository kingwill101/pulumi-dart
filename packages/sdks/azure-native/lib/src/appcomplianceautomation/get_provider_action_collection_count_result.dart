import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getProviderActionCollectionCount.
class const GetProviderActionCollectionCountResult({
  /// The count of the specified resource.
  final int? count,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'count': ?count};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(count: pulumi.decodeOptional(map['count'], pulumi.decodeInt));
  }
}
