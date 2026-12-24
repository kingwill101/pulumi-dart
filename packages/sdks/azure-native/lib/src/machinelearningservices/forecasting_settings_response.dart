import 'package:pulumi/pulumi.dart' as pulumi;

import 'auto_forecast_horizon_response.dart';
import 'auto_seasonality_response.dart';
import 'auto_target_lags_response.dart';
import 'auto_target_rolling_window_size_response.dart';
import 'custom_forecast_horizon_response.dart';
import 'custom_seasonality_response.dart';
import 'custom_target_lags_response.dart';
import 'custom_target_rolling_window_size_response.dart';

/// Forecasting specific parameters.
class ForecastingSettingsResponse {
  /// Country or region for holidays for forecasting tasks.
  /// These should be ISO 3166 two-letter country/region codes, for example 'US' or 'GB'.
  final pulumi.Input<String?>? countryOrRegionForHolidays;

  /// Number of periods between the origin time of one CV fold and the next fold. For
  /// example, if `CVStepSize` = 3 for daily data, the origin time for each fold will be
  /// three days apart.
  final pulumi.Input<int?>? cvStepSize;

  /// Flag for generating lags for the numeric features.
  final pulumi.Input<String?>? featureLags;

  /// The desired maximum forecast horizon in units of time-series frequency.
  final pulumi.Input<dynamic>? forecastHorizon;

  /// When forecasting, this parameter represents the period with which the forecast is desired, for example daily, weekly, yearly, etc. The forecast frequency is dataset frequency by default.
  final pulumi.Input<String?>? frequency;

  /// Set time series seasonality as an integer multiple of the series frequency.
  /// If seasonality is set to 'auto', it will be inferred.
  final pulumi.Input<dynamic>? seasonality;

  /// The parameter defining how if AutoML should handle short time series.
  final pulumi.Input<String?>? shortSeriesHandlingConfig;

  /// Target aggregate function.
  final pulumi.Input<String?>? targetAggregateFunction;

  /// The number of past periods to lag from the target column.
  final pulumi.Input<dynamic>? targetLags;

  /// The number of past periods used to create a rolling window average of the target column.
  final pulumi.Input<dynamic>? targetRollingWindowSize;

  /// The name of the time column. This parameter is required when forecasting to specify the datetime column in the input data used for building the time series and inferring its frequency.
  final pulumi.Input<String?>? timeColumnName;

  /// The names of columns used to group a timeseries. It can be used to create multiple series.
  /// If grain is not defined, the data set is assumed to be one time-series. This parameter is used with task type forecasting.
  final pulumi.Input<List<String>?>? timeSeriesIdColumnNames;

  /// Configure STL Decomposition of the time-series target column.
  final pulumi.Input<String?>? useStl;

  /// Creates a new [ForecastingSettingsResponse].
  /// [countryOrRegionForHolidays] Country or region for holidays for forecasting tasks.
  /// [cvStepSize] Number of periods between the origin time of one CV fold and the next fold. For
  /// [featureLags] Flag for generating lags for the numeric features.
  /// [forecastHorizon] The desired maximum forecast horizon in units of time-series frequency.
  /// [frequency] When forecasting, this parameter represents the period with which the forecast is desired, for example daily, weekly, yearly, etc. The forecast frequency is dataset frequency by default.
  /// [seasonality] Set time series seasonality as an integer multiple of the series frequency.
  /// [shortSeriesHandlingConfig] The parameter defining how if AutoML should handle short time series.
  /// [targetAggregateFunction] Target aggregate function.
  /// [targetLags] The number of past periods to lag from the target column.
  /// [targetRollingWindowSize] The number of past periods used to create a rolling window average of the target column.
  /// [timeColumnName] The name of the time column. This parameter is required when forecasting to specify the datetime column in the input data used for building the time series and inferring its frequency.
  /// [timeSeriesIdColumnNames] The names of columns used to group a timeseries. It can be used to create multiple series.
  /// [useStl] Configure STL Decomposition of the time-series target column.
  new({
    this.countryOrRegionForHolidays,
    this.cvStepSize,
    pulumi.Input<String?>? featureLags,
    this.forecastHorizon,
    this.frequency,
    this.seasonality,
    pulumi.Input<String?>? shortSeriesHandlingConfig,
    pulumi.Input<String?>? targetAggregateFunction,
    this.targetLags,
    this.targetRollingWindowSize,
    this.timeColumnName,
    this.timeSeriesIdColumnNames,
    pulumi.Input<String?>? useStl,
  }) : featureLags = featureLags ?? pulumi.Input.fromValue('None'),
       shortSeriesHandlingConfig =
           shortSeriesHandlingConfig ?? pulumi.Input.fromValue('Auto'),
       targetAggregateFunction =
           targetAggregateFunction ?? pulumi.Input.fromValue('None'),
       useStl = useStl ?? pulumi.Input.fromValue('None');

  /// Typed view of [forecastHorizon].
  pulumi.Output<ForecastingSettingsResponseForecastHorizonUnion?>?
  get forecastHorizonValue => switch (forecastHorizon) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<ForecastingSettingsResponseForecastHorizonUnion?>(
        input,
        (value) => value == null
            ? null
            : ForecastingSettingsResponseForecastHorizonUnion.fromValue(value),
      ),
  };

  /// Typed view of [seasonality].
  pulumi.Output<ForecastingSettingsResponseSeasonalityUnion?>?
  get seasonalityValue => switch (seasonality) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<ForecastingSettingsResponseSeasonalityUnion?>(
        input,
        (value) => value == null
            ? null
            : ForecastingSettingsResponseSeasonalityUnion.fromValue(value),
      ),
  };

  /// Typed view of [targetLags].
  pulumi.Output<ForecastingSettingsResponseTargetLagsUnion?>?
  get targetLagsValue => switch (targetLags) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<ForecastingSettingsResponseTargetLagsUnion?>(
        input,
        (value) => value == null
            ? null
            : ForecastingSettingsResponseTargetLagsUnion.fromValue(value),
      ),
  };

  /// Typed view of [targetRollingWindowSize].
  pulumi.Output<ForecastingSettingsResponseTargetRollingWindowSizeUnion?>?
  get targetRollingWindowSizeValue => switch (targetRollingWindowSize) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        ForecastingSettingsResponseTargetRollingWindowSizeUnion?
      >(
        input,
        (value) => value == null
            ? null
            : ForecastingSettingsResponseTargetRollingWindowSizeUnion.fromValue(
                value,
              ),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'countryOrRegionForHolidays': ?countryOrRegionForHolidays,
      'cvStepSize': ?cvStepSize,
      'featureLags': ?featureLags,
      'forecastHorizon': ?forecastHorizon,
      'frequency': ?frequency,
      'seasonality': ?seasonality,
      'shortSeriesHandlingConfig': ?shortSeriesHandlingConfig,
      'targetAggregateFunction': ?targetAggregateFunction,
      'targetLags': ?targetLags,
      'targetRollingWindowSize': ?targetRollingWindowSize,
      'timeColumnName': ?timeColumnName,
      'timeSeriesIdColumnNames': ?timeSeriesIdColumnNames,
      'useStl': ?useStl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      countryOrRegionForHolidays: pulumi.decodeOptionalInput(
        map['countryOrRegionForHolidays'],
        pulumi.decodeString,
      ),
      cvStepSize: pulumi.decodeOptionalInput(
        map['cvStepSize'],
        pulumi.decodeInt,
      ),
      featureLags: pulumi.decodeOptionalInput(
        map['featureLags'],
        pulumi.decodeString,
      ),
      forecastHorizon: pulumi.decodeOptionalInput(
        map['forecastHorizon'],
        (value) => value,
      ),
      frequency: pulumi.decodeOptionalInput(
        map['frequency'],
        pulumi.decodeString,
      ),
      seasonality: pulumi.decodeOptionalInput(
        map['seasonality'],
        (value) => value,
      ),
      shortSeriesHandlingConfig: pulumi.decodeOptionalInput(
        map['shortSeriesHandlingConfig'],
        pulumi.decodeString,
      ),
      targetAggregateFunction: pulumi.decodeOptionalInput(
        map['targetAggregateFunction'],
        pulumi.decodeString,
      ),
      targetLags: pulumi.decodeOptionalInput(
        map['targetLags'],
        (value) => value,
      ),
      targetRollingWindowSize: pulumi.decodeOptionalInput(
        map['targetRollingWindowSize'],
        (value) => value,
      ),
      timeColumnName: pulumi.decodeOptionalInput(
        map['timeColumnName'],
        pulumi.decodeString,
      ),
      timeSeriesIdColumnNames: pulumi.decodeOptionalInput(
        map['timeSeriesIdColumnNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      useStl: pulumi.decodeOptionalInput(map['useStl'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'mode' wire property.
sealed class ForecastingSettingsResponseForecastHorizonUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ForecastingSettingsResponseForecastHorizonUnion item => item,
    AutoForecastHorizonResponse item =>
      ForecastingSettingsResponseForecastHorizonUnionAsAutoForecastHorizonResponse(
        item,
      ),
    CustomForecastHorizonResponse item =>
      ForecastingSettingsResponseForecastHorizonUnionAsCustomForecastHorizonResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      ForecastingSettingsResponseForecastHorizonUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ForecastingSettingsResponseForecastHorizonUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['mode']) {
    'Auto' =>
      ForecastingSettingsResponseForecastHorizonUnionAsAutoForecastHorizonResponse(
        AutoForecastHorizonResponse.fromMap(map),
      ),
    'Custom' =>
      ForecastingSettingsResponseForecastHorizonUnionAsCustomForecastHorizonResponse(
        CustomForecastHorizonResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown ForecastingSettingsResponseForecastHorizonUnion discriminator',
    ),
  };
}

final class const ForecastingSettingsResponseForecastHorizonUnionAsAutoForecastHorizonResponse(
  final AutoForecastHorizonResponse value,
) extends ForecastingSettingsResponseForecastHorizonUnion {
  @override
  Map<String, dynamic> toMap() => {'mode': 'Auto', ...value.toMap()};
}

final class const ForecastingSettingsResponseForecastHorizonUnionAsCustomForecastHorizonResponse(
  final CustomForecastHorizonResponse value,
) extends ForecastingSettingsResponseForecastHorizonUnion {
  @override
  Map<String, dynamic> toMap() => {'mode': 'Custom', ...value.toMap()};
}

/// Typed variants selected by the 'mode' wire property.
sealed class ForecastingSettingsResponseSeasonalityUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ForecastingSettingsResponseSeasonalityUnion item => item,
    AutoSeasonalityResponse item =>
      ForecastingSettingsResponseSeasonalityUnionAsAutoSeasonalityResponse(
        item,
      ),
    CustomSeasonalityResponse item =>
      ForecastingSettingsResponseSeasonalityUnionAsCustomSeasonalityResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      ForecastingSettingsResponseSeasonalityUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ForecastingSettingsResponseSeasonalityUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['mode']) {
    'Auto' =>
      ForecastingSettingsResponseSeasonalityUnionAsAutoSeasonalityResponse(
        AutoSeasonalityResponse.fromMap(map),
      ),
    'Custom' =>
      ForecastingSettingsResponseSeasonalityUnionAsCustomSeasonalityResponse(
        CustomSeasonalityResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown ForecastingSettingsResponseSeasonalityUnion discriminator',
    ),
  };
}

final class const ForecastingSettingsResponseSeasonalityUnionAsAutoSeasonalityResponse(
  final AutoSeasonalityResponse value,
) extends ForecastingSettingsResponseSeasonalityUnion {
  @override
  Map<String, dynamic> toMap() => {'mode': 'Auto', ...value.toMap()};
}

final class const ForecastingSettingsResponseSeasonalityUnionAsCustomSeasonalityResponse(
  final CustomSeasonalityResponse value,
) extends ForecastingSettingsResponseSeasonalityUnion {
  @override
  Map<String, dynamic> toMap() => {'mode': 'Custom', ...value.toMap()};
}

/// Typed variants selected by the 'mode' wire property.
sealed class ForecastingSettingsResponseTargetLagsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ForecastingSettingsResponseTargetLagsUnion item => item,
    AutoTargetLagsResponse item =>
      ForecastingSettingsResponseTargetLagsUnionAsAutoTargetLagsResponse(item),
    CustomTargetLagsResponse item =>
      ForecastingSettingsResponseTargetLagsUnionAsCustomTargetLagsResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      ForecastingSettingsResponseTargetLagsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ForecastingSettingsResponseTargetLagsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['mode']) {
    'Auto' =>
      ForecastingSettingsResponseTargetLagsUnionAsAutoTargetLagsResponse(
        AutoTargetLagsResponse.fromMap(map),
      ),
    'Custom' =>
      ForecastingSettingsResponseTargetLagsUnionAsCustomTargetLagsResponse(
        CustomTargetLagsResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown ForecastingSettingsResponseTargetLagsUnion discriminator',
    ),
  };
}

final class const ForecastingSettingsResponseTargetLagsUnionAsAutoTargetLagsResponse(
  final AutoTargetLagsResponse value,
) extends ForecastingSettingsResponseTargetLagsUnion {
  @override
  Map<String, dynamic> toMap() => {'mode': 'Auto', ...value.toMap()};
}

final class const ForecastingSettingsResponseTargetLagsUnionAsCustomTargetLagsResponse(
  final CustomTargetLagsResponse value,
) extends ForecastingSettingsResponseTargetLagsUnion {
  @override
  Map<String, dynamic> toMap() => {'mode': 'Custom', ...value.toMap()};
}

/// Typed variants selected by the 'mode' wire property.
sealed class ForecastingSettingsResponseTargetRollingWindowSizeUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ForecastingSettingsResponseTargetRollingWindowSizeUnion item => item,
    AutoTargetRollingWindowSizeResponse item =>
      ForecastingSettingsResponseTargetRollingWindowSizeUnionAsAutoTargetRollingWindowSizeResponse(
        item,
      ),
    CustomTargetRollingWindowSizeResponse item =>
      ForecastingSettingsResponseTargetRollingWindowSizeUnionAsCustomTargetRollingWindowSizeResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      ForecastingSettingsResponseTargetRollingWindowSizeUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ForecastingSettingsResponseTargetRollingWindowSizeUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['mode']) {
    'Auto' =>
      ForecastingSettingsResponseTargetRollingWindowSizeUnionAsAutoTargetRollingWindowSizeResponse(
        AutoTargetRollingWindowSizeResponse.fromMap(map),
      ),
    'Custom' =>
      ForecastingSettingsResponseTargetRollingWindowSizeUnionAsCustomTargetRollingWindowSizeResponse(
        CustomTargetRollingWindowSizeResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown ForecastingSettingsResponseTargetRollingWindowSizeUnion discriminator',
    ),
  };
}

final class const ForecastingSettingsResponseTargetRollingWindowSizeUnionAsAutoTargetRollingWindowSizeResponse(
  final AutoTargetRollingWindowSizeResponse value,
) extends ForecastingSettingsResponseTargetRollingWindowSizeUnion {
  @override
  Map<String, dynamic> toMap() => {'mode': 'Auto', ...value.toMap()};
}

final class const ForecastingSettingsResponseTargetRollingWindowSizeUnionAsCustomTargetRollingWindowSizeResponse(
  final CustomTargetRollingWindowSizeResponse value,
) extends ForecastingSettingsResponseTargetRollingWindowSizeUnion {
  @override
  Map<String, dynamic> toMap() => {'mode': 'Custom', ...value.toMap()};
}
