// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storage_get_object_signed_url_get_object_signed_url_args_doc}
/// Arguments for getObjectSignedUrl.
/// {@endtemplate}
/// {@macro pulumi_storage_get_object_signed_url_get_object_signed_url_args_doc}
class const GetObjectSignedUrlArgs({
  /// The name of the bucket to read the object from
  required final pulumi.Input<String> bucket,

  /// The [MD5 digest](https://cloud.google.com/storage/docs/hashes-etags#_MD5) value in Base64.
  /// Typically retrieved from `google_storage_bucket_object.object.md5hash` attribute.
  /// If you provide this in the datasource, the client (e.g. browser, curl) must provide the `Content-MD5` HTTP header with this same value in its request.
  final pulumi.Input<String?>? contentMd5,

  /// If you specify this in the datasource, the client must provide the `Content-Type` HTTP header with the same value in its request.
  final pulumi.Input<String?>? contentType,

  /// What Google service account credentials json should be used to sign the URL.
  /// This data source checks the following locations for credentials, in order of preference: data source `credentials` attribute, provider `credentials` attribute and finally the GOOGLE_APPLICATION_CREDENTIALS environment variable.
  ///
  /// &gt; **NOTE** the default google credentials configured by `gcloud` sdk or the service account associated with a compute instance cannot be used, because these do not include the private key required to sign the URL. A valid `json` service account credentials key file must be used, as generated via Google cloud console.
  final pulumi.Input<String?>? credentials,

  /// For how long shall the signed URL be valid (defaults to 1 hour - i.e. `1h`).
  /// See [here](https://golang.org/pkg/time/#ParseDuration) for info on valid duration formats.
  final pulumi.Input<String?>? duration,

  /// As needed. The server checks to make sure that the client provides matching values in requests using the signed URL.
  /// Any header starting with `x-goog-` is accepted but see the [Google Docs](https://cloud.google.com/storage/docs/xml-api/reference-headers) for list of headers that are supported by Google.
  final pulumi.Input<Map<String, String>?>? extensionHeaders,

  /// What HTTP Method will the signed URL allow (defaults to `GET`)
  final pulumi.Input<String?>? httpMethod,

  /// The full path to the object inside the bucket
  required final pulumi.Input<String> path,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': bucket,
      'contentMd5': ?contentMd5,
      'contentType': ?contentType,
      'credentials': ?credentials,
      'duration': ?duration,
      'extensionHeaders': ?extensionHeaders,
      'httpMethod': ?httpMethod,
      'path': path,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      contentMd5: pulumi.decodeOptionalInput(
        map['contentMd5'],
        pulumi.decodeString,
      ),
      contentType: pulumi.decodeOptionalInput(
        map['contentType'],
        pulumi.decodeString,
      ),
      credentials: pulumi.decodeOptionalInput(
        map['credentials'],
        pulumi.decodeString,
      ),
      duration: pulumi.decodeOptionalInput(
        map['duration'],
        pulumi.decodeString,
      ),
      extensionHeaders: pulumi.decodeOptionalInput(
        map['extensionHeaders'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      httpMethod: pulumi.decodeOptionalInput(
        map['httpMethod'],
        pulumi.decodeString,
      ),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
    );
  }
}
