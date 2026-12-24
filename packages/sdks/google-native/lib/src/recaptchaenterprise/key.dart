import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_recaptchaenterprise_v1_android_key_settings_response.dart';
import 'google_cloud_recaptchaenterprise_v1_ioskey_settings_response.dart';
import 'google_cloud_recaptchaenterprise_v1_testing_options_response.dart';
import 'google_cloud_recaptchaenterprise_v1_waf_settings_response.dart';
import 'google_cloud_recaptchaenterprise_v1_web_key_settings_response.dart';
import 'key_args.dart';

/// Creates a new reCAPTCHA Enterprise key.
class Key extends pulumi.CustomResource {
  /// Settings for keys that can be used by Android apps.
  late final pulumi.Output<
    GoogleCloudRecaptchaenterpriseV1AndroidKeySettingsResponse
  >
  androidSettings;

  /// The timestamp corresponding to the creation of this key.
  late final pulumi.Output<String> createTime;

  /// Human-readable display name of this key. Modifiable by user.
  late final pulumi.Output<String> displayName;

  /// Settings for keys that can be used by iOS apps.
  late final pulumi.Output<
    GoogleCloudRecaptchaenterpriseV1IOSKeySettingsResponse
  >
  iosSettings;

  /// Optional. See [Creating and managing labels] (https://cloud.google.com/recaptcha-enterprise/docs/labels).
  late final pulumi.Output<Map<String, String>> labels;

  /// Identifier. The resource name for the Key in the format `projects/{project}/keys/{key}`.
  late final pulumi.Output<String> name;
  late final pulumi.Output<String> project;

  /// Optional. Options for user acceptance testing.
  late final pulumi.Output<
    GoogleCloudRecaptchaenterpriseV1TestingOptionsResponse
  >
  testingOptions;

  /// Optional. Settings for WAF
  late final pulumi.Output<GoogleCloudRecaptchaenterpriseV1WafSettingsResponse>
  wafSettings;

  /// Settings for keys that can be used by websites.
  late final pulumi.Output<
    GoogleCloudRecaptchaenterpriseV1WebKeySettingsResponse
  >
  webSettings;

  /// Creates a new [Key].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [Key]. {@macro pulumi_recaptchaenterprise_v1_key_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  Key(String name, {KeyArgs? args, pulumi.CustomResourceOptions? options})
    : super(
        'google-native:recaptchaenterprise/v1:Key',
        name,
        pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
        pulumi.CustomResourceOptions(
          version: '0.32.0',
          replaceOnChanges: ['project'],
        ).merge(options),
      ) {
    androidSettings =
        registerOutput<
          GoogleCloudRecaptchaenterpriseV1AndroidKeySettingsResponse
        >(
          'androidSettings',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            GoogleCloudRecaptchaenterpriseV1AndroidKeySettingsResponse.fromMap,
          ),
        );
    createTime = registerOutput<String>('createTime');
    displayName = registerOutput<String>('displayName');
    iosSettings =
        registerOutput<GoogleCloudRecaptchaenterpriseV1IOSKeySettingsResponse>(
          'iosSettings',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            GoogleCloudRecaptchaenterpriseV1IOSKeySettingsResponse.fromMap,
          ),
        );
    labels = registerOutput<Map<String, String>>(
      'labels',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    this.name = registerOutput<String>('name');
    project = registerOutput<String>('project');
    testingOptions =
        registerOutput<GoogleCloudRecaptchaenterpriseV1TestingOptionsResponse>(
          'testingOptions',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            GoogleCloudRecaptchaenterpriseV1TestingOptionsResponse.fromMap,
          ),
        );
    wafSettings =
        registerOutput<GoogleCloudRecaptchaenterpriseV1WafSettingsResponse>(
          'wafSettings',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            GoogleCloudRecaptchaenterpriseV1WafSettingsResponse.fromMap,
          ),
        );
    webSettings =
        registerOutput<GoogleCloudRecaptchaenterpriseV1WebKeySettingsResponse>(
          'webSettings',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            GoogleCloudRecaptchaenterpriseV1WebKeySettingsResponse.fromMap,
          ),
        );
  }

  /// Creates a typed reference to an existing [Key] resource.
  Key.reference(String urn)
    : super(
        'google-native:recaptchaenterprise/v1:Key',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    androidSettings =
        registerOutput<
          GoogleCloudRecaptchaenterpriseV1AndroidKeySettingsResponse
        >(
          'androidSettings',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            GoogleCloudRecaptchaenterpriseV1AndroidKeySettingsResponse.fromMap,
          ),
        );
    createTime = registerOutput<String>('createTime');
    displayName = registerOutput<String>('displayName');
    iosSettings =
        registerOutput<GoogleCloudRecaptchaenterpriseV1IOSKeySettingsResponse>(
          'iosSettings',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            GoogleCloudRecaptchaenterpriseV1IOSKeySettingsResponse.fromMap,
          ),
        );
    labels = registerOutput<Map<String, String>>(
      'labels',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    name = registerOutput<String>('name');
    project = registerOutput<String>('project');
    testingOptions =
        registerOutput<GoogleCloudRecaptchaenterpriseV1TestingOptionsResponse>(
          'testingOptions',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            GoogleCloudRecaptchaenterpriseV1TestingOptionsResponse.fromMap,
          ),
        );
    wafSettings =
        registerOutput<GoogleCloudRecaptchaenterpriseV1WafSettingsResponse>(
          'wafSettings',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            GoogleCloudRecaptchaenterpriseV1WafSettingsResponse.fromMap,
          ),
        );
    webSettings =
        registerOutput<GoogleCloudRecaptchaenterpriseV1WebKeySettingsResponse>(
          'webSettings',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            GoogleCloudRecaptchaenterpriseV1WebKeySettingsResponse.fromMap,
          ),
        );
  }
}
