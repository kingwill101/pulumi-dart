// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZoneCacheVariantsValue({
  /// List of strings with the MIME types of all the variants that should be served for avif.
  required final pulumi.Input<List<String>> avifs,

  /// List of strings with the MIME types of all the variants that should be served for bmp.
  required final pulumi.Input<List<String>> bmps,

  /// List of strings with the MIME types of all the variants that should be served for gif.
  required final pulumi.Input<List<String>> gifs,

  /// List of strings with the MIME types of all the variants that should be served for jp2.
  required final pulumi.Input<List<String>> jp2s,

  /// List of strings with the MIME types of all the variants that should be served for jpeg.
  required final pulumi.Input<List<String>> jpegs,

  /// List of strings with the MIME types of all the variants that should be served for jpg2.
  required final pulumi.Input<List<String>> jpg2s,

  /// List of strings with the MIME types of all the variants that should be served for jpg.
  required final pulumi.Input<List<String>> jpgs,

  /// List of strings with the MIME types of all the variants that should be served for png.
  required final pulumi.Input<List<String>> pngs,

  /// List of strings with the MIME types of all the variants that should be served for tiff.
  required final pulumi.Input<List<String>> tiffs,

  /// List of strings with the MIME types of all the variants that should be served for tif.
  required final pulumi.Input<List<String>> tifs,

  /// List of strings with the MIME types of all the variants that should be served for webp.
  required final pulumi.Input<List<String>> webps,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'avifs': avifs,
      'bmps': bmps,
      'gifs': gifs,
      'jp2s': jp2s,
      'jpegs': jpegs,
      'jpg2s': jpg2s,
      'jpgs': jpgs,
      'pngs': pngs,
      'tiffs': tiffs,
      'tifs': tifs,
      'webps': webps,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      avifs: pulumi.decodeInput(
        map['avifs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      bmps: pulumi.decodeInput(
        map['bmps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      gifs: pulumi.decodeInput(
        map['gifs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      jp2s: pulumi.decodeInput(
        map['jp2s'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      jpegs: pulumi.decodeInput(
        map['jpegs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      jpg2s: pulumi.decodeInput(
        map['jpg2s'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      jpgs: pulumi.decodeInput(
        map['jpgs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      pngs: pulumi.decodeInput(
        map['pngs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tiffs: pulumi.decodeInput(
        map['tiffs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tifs: pulumi.decodeInput(
        map['tifs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      webps: pulumi.decodeInput(
        map['webps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
