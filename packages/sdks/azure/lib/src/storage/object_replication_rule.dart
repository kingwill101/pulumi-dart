// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ObjectReplicationRule({
  /// The time after which the Block Blobs created will be copies to the destination. Possible values are `OnlyNewObjects`, `Everything` and time in RFC3339 format: `2006-01-02T15:04:00Z`. Defaults to `OnlyNewObjects`.
  final pulumi.Input<String?>? copyBlobsCreatedAfter,

  /// The destination storage container name.
  required final pulumi.Input<String> destinationContainerName,

  /// Specifies a list of filters prefixes, the blobs whose names begin with which will be replicated.
  final pulumi.Input<List<String>?>? filterOutBlobsWithPrefixes,
  final pulumi.Input<String?>? name,

  /// The source storage container name.
  required final pulumi.Input<String> sourceContainerName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'copyBlobsCreatedAfter': ?copyBlobsCreatedAfter,
      'destinationContainerName': destinationContainerName,
      'filterOutBlobsWithPrefixes': ?filterOutBlobsWithPrefixes,
      'name': ?name,
      'sourceContainerName': sourceContainerName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      copyBlobsCreatedAfter: pulumi.decodeOptionalInput(
        map['copyBlobsCreatedAfter'],
        pulumi.decodeString,
      ),
      destinationContainerName: pulumi.decodeInput(
        map['destinationContainerName'],
        pulumi.decodeString,
      ),
      filterOutBlobsWithPrefixes: pulumi.decodeOptionalInput(
        map['filterOutBlobsWithPrefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      sourceContainerName: pulumi.decodeInput(
        map['sourceContainerName'],
        pulumi.decodeString,
      ),
    );
  }
}
