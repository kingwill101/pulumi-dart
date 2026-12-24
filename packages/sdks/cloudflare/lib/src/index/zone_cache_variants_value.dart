// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ZoneCacheVariantsValue({
  /// List of strings with the MIME types of all the variants that should be served for avif.
  final pulumi.Input<List<String>?>? avifs,

  /// List of strings with the MIME types of all the variants that should be served for bmp.
  final pulumi.Input<List<String>?>? bmps,

  /// List of strings with the MIME types of all the variants that should be served for gif.
  final pulumi.Input<List<String>?>? gifs,

  /// List of strings with the MIME types of all the variants that should be served for jp2.
  final pulumi.Input<List<String>?>? jp2s,

  /// List of strings with the MIME types of all the variants that should be served for jpeg.
  final pulumi.Input<List<String>?>? jpegs,

  /// List of strings with the MIME types of all the variants that should be served for jpg2.
  final pulumi.Input<List<String>?>? jpg2s,

  /// List of strings with the MIME types of all the variants that should be served for jpg.
  final pulumi.Input<List<String>?>? jpgs,

  /// List of strings with the MIME types of all the variants that should be served for png.
  final pulumi.Input<List<String>?>? pngs,

  /// List of strings with the MIME types of all the variants that should be served for tiff.
  final pulumi.Input<List<String>?>? tiffs,

  /// List of strings with the MIME types of all the variants that should be served for tif.
  final pulumi.Input<List<String>?>? tifs,

  /// List of strings with the MIME types of all the variants that should be served for webp.
  final pulumi.Input<List<String>?>? webps,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'avifs': ?avifs,
      'bmps': ?bmps,
      'gifs': ?gifs,
      'jp2s': ?jp2s,
      'jpegs': ?jpegs,
      'jpg2s': ?jpg2s,
      'jpgs': ?jpgs,
      'pngs': ?pngs,
      'tiffs': ?tiffs,
      'tifs': ?tifs,
      'webps': ?webps,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      avifs: pulumi.decodeOptionalInput(
        map['avifs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      bmps: pulumi.decodeOptionalInput(
        map['bmps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      gifs: pulumi.decodeOptionalInput(
        map['gifs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      jp2s: pulumi.decodeOptionalInput(
        map['jp2s'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      jpegs: pulumi.decodeOptionalInput(
        map['jpegs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      jpg2s: pulumi.decodeOptionalInput(
        map['jpg2s'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      jpgs: pulumi.decodeOptionalInput(
        map['jpgs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      pngs: pulumi.decodeOptionalInput(
        map['pngs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tiffs: pulumi.decodeOptionalInput(
        map['tiffs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tifs: pulumi.decodeOptionalInput(
        map['tifs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      webps: pulumi.decodeOptionalInput(
        map['webps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
