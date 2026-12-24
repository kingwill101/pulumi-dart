// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Blob resources.
class const BlobState({
  /// The access tier of the storage blob. Possible values are `Archive`, `Cool` and `Hot`.
  final pulumi.Input<String?>? accessTier,

  /// Controls the [cache control header](https://developer.mozilla.org/en-US/docs/Web/HTTP/Headers/Cache-Control) content of the response when blob is requested .
  final pulumi.Input<String?>? cacheControl,

  /// The MD5 sum of the blob contents. Cannot be defined if `sourceUri` is defined, or if blob type is Append or Page. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? contentMd5,

  /// The content type of the storage blob. Cannot be defined if `sourceUri` is defined. Defaults to `application/octet-stream`.
  final pulumi.Input<String?>? contentType,

  /// The encryption scope to use for this blob.
  final pulumi.Input<String?>? encryptionScope,

  /// A map of custom blob metadata.
  final pulumi.Input<Map<String, String>?>? metadata,

  /// The name of the storage blob. Must be unique within the storage container the blob is located. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The number of workers per CPU core to run for concurrent uploads. Defaults to `8`. Changing this forces a new resource to be created.
  ///
  /// &gt; **NOTE:** `parallelism` is only applicable for Page blobs - support for [Block Blobs is blocked on the upstream issue](https://github.com/jackofallops/giovanni/issues/15).
  final pulumi.Input<int?>? parallelism,

  /// Used only for `page` blobs to specify the size in bytes of the blob to be created. Must be a multiple of 512. Defaults to `0`. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** `size` is required if `sourceUri` is not set.
  final pulumi.Input<int?>? size,

  /// An absolute path to a file on the local system. This field cannot be specified for Append blobs and cannot be specified if `sourceContent` or `sourceUri` is specified. Changing this forces a new resource to be created.
  final pulumi.Input<dynamic>? source,

  /// The content for this blob which should be defined inline. This field can only be specified for Block blobs and cannot be specified if `source` or `sourceUri` is specified. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? sourceContent,

  /// The URI of an existing blob, or a file in the Azure File service, to use as the source contents for the blob to be created. Changing this forces a new resource to be created. This field cannot be specified for Append blobs and cannot be specified if `source` or `sourceContent` is specified.
  final pulumi.Input<String?>? sourceUri,

  /// Specifies the storage account in which to create the storage container. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** This property is deprecated in favour of `storageContainerId` and will be removed in version 5.0 of the AzureRM Provider.
  final pulumi.Input<String?>? storageAccountName,

  /// The ID of the storage container in which this blob should be created. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? storageContainerId,

  /// The name of the storage container in which this blob should be created. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** This property is deprecated in favour of `storageContainerId` and will be removed in version 5.0 of the AzureRM Provider.
  final pulumi.Input<String?>? storageContainerName,

  /// The type of the storage blob to be created. Possible values are `Append`, `Block` or `Page`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? type,

  /// The URL of the blob
  final pulumi.Input<String?>? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessTier': ?accessTier,
      'cacheControl': ?cacheControl,
      'contentMd5': ?contentMd5,
      'contentType': ?contentType,
      'encryptionScope': ?encryptionScope,
      'metadata': ?metadata,
      'name': ?name,
      'parallelism': ?parallelism,
      'size': ?size,
      'source': ?source,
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
      source: pulumi.decodeOptionalInput(map['source'], (value) => value),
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
