// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ZipBlob resources.
class const ZipBlobState({
  final pulumi.Input<String?>? accessTier,
  final pulumi.Input<String?>? cacheControl,
  final pulumi.Input<dynamic>? content,
  final pulumi.Input<String?>? contentMd5,
  final pulumi.Input<String?>? contentType,
  final pulumi.Input<String?>? encryptionScope,
  final pulumi.Input<Map<String, String>?>? metadata,
  final pulumi.Input<String?>? name,
  final pulumi.Input<int?>? parallelism,
  final pulumi.Input<int?>? size,
  final pulumi.Input<String?>? sourceContent,
  final pulumi.Input<String?>? sourceUri,
  final pulumi.Input<String?>? storageAccountName,
  final pulumi.Input<String?>? storageContainerId,
  final pulumi.Input<String?>? storageContainerName,
  final pulumi.Input<String?>? type,
  final pulumi.Input<String?>? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessTier': ?accessTier,
      'cacheControl': ?cacheControl,
      'content': ?content,
      'contentMd5': ?contentMd5,
      'contentType': ?contentType,
      'encryptionScope': ?encryptionScope,
      'metadata': ?metadata,
      'name': ?name,
      'parallelism': ?parallelism,
      'size': ?size,
      'sourceContent': ?sourceContent,
      'sourceUri': ?sourceUri,
      'storageAccountName': ?storageAccountName,
      'storageContainerId': ?storageContainerId,
      'storageContainerName': ?storageContainerName,
      'type': ?type,
      'url': ?url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessTier: pulumi.decodeOptionalInput(
        map['accessTier'],
        pulumi.decodeString,
      ),
      cacheControl: pulumi.decodeOptionalInput(
        map['cacheControl'],
        pulumi.decodeString,
      ),
      content: pulumi.decodeOptionalInput(map['content'], (value) => value),
      contentMd5: pulumi.decodeOptionalInput(
        map['contentMd5'],
        pulumi.decodeString,
      ),
      contentType: pulumi.decodeOptionalInput(
        map['contentType'],
        pulumi.decodeString,
      ),
      encryptionScope: pulumi.decodeOptionalInput(
        map['encryptionScope'],
        pulumi.decodeString,
      ),
      metadata: pulumi.decodeOptionalInput(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parallelism: pulumi.decodeOptionalInput(
        map['parallelism'],
        pulumi.decodeInt,
      ),
      size: pulumi.decodeOptionalInput(map['size'], pulumi.decodeInt),
      sourceContent: pulumi.decodeOptionalInput(
        map['sourceContent'],
        pulumi.decodeString,
      ),
      sourceUri: pulumi.decodeOptionalInput(
        map['sourceUri'],
        pulumi.decodeString,
      ),
      storageAccountName: pulumi.decodeOptionalInput(
        map['storageAccountName'],
        pulumi.decodeString,
      ),
      storageContainerId: pulumi.decodeOptionalInput(
        map['storageContainerId'],
        pulumi.decodeString,
      ),
      storageContainerName: pulumi.decodeOptionalInput(
        map['storageContainerName'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
    );
  }
}
