// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mlflow_model_job_input_response.dart';

/// Settings used for training the model.
/// For more information on the available settings please visit the official documentation:
/// https://docs.microsoft.com/en-us/azure/machine-learning/how-to-auto-train-image-models.
class ImageModelSettingsClassificationResponse {
  /// Settings for advanced scenarios.
  final pulumi.Input<String?>? advancedSettings;

  /// Enable AMSGrad when optimizer is 'adam' or 'adamw'.
  final pulumi.Input<bool?>? amsGradient;

  /// Settings for using Augmentations.
  final pulumi.Input<String?>? augmentations;

  /// Value of 'beta1' when optimizer is 'adam' or 'adamw'. Must be a float in the range [0, 1].
  final pulumi.Input<double?>? beta1;

  /// Value of 'beta2' when optimizer is 'adam' or 'adamw'. Must be a float in the range [0, 1].
  final pulumi.Input<double?>? beta2;

  /// Frequency to store model checkpoints. Must be a positive integer.
  final pulumi.Input<int?>? checkpointFrequency;

  /// The pretrained checkpoint model for incremental training.
  final pulumi.Input<MLFlowModelJobInputResponse?>? checkpointModel;

  /// The id of a previous run that has a pretrained checkpoint for incremental training.
  final pulumi.Input<String?>? checkpointRunId;

  /// Whether to use distributed training.
  final pulumi.Input<bool?>? distributed;

  /// Enable early stopping logic during training.
  final pulumi.Input<bool?>? earlyStopping;

  /// Minimum number of epochs or validation evaluations to wait before primary metric improvement
  /// is tracked for early stopping. Must be a positive integer.
  final pulumi.Input<int?>? earlyStoppingDelay;

  /// Minimum number of epochs or validation evaluations with no primary metric improvement before
  /// the run is stopped. Must be a positive integer.
  final pulumi.Input<int?>? earlyStoppingPatience;

  /// Enable normalization when exporting ONNX model.
  final pulumi.Input<bool?>? enableOnnxNormalization;

  /// Frequency to evaluate validation dataset to get metric scores. Must be a positive integer.
  final pulumi.Input<int?>? evaluationFrequency;

  /// Gradient accumulation means running a configured number of "GradAccumulationStep" steps without
  /// updating the model weights while accumulating the gradients of those steps, and then using
  /// the accumulated gradients to compute the weight updates. Must be a positive integer.
  final pulumi.Input<int?>? gradientAccumulationStep;

  /// Number of layers to freeze for the model. Must be a positive integer.
  /// For instance, passing 2 as value for 'seresnext' means
  /// freezing layer0 and layer1. For a full list of models supported and details on layer freeze, please
  /// see: https://docs.microsoft.com/en-us/azure/machine-learning/how-to-auto-train-image-models.
  final pulumi.Input<int?>? layersToFreeze;

  /// Initial learning rate. Must be a float in the range [0, 1].
  final pulumi.Input<double?>? learningRate;

  /// Learning rate scheduler enum.
  final pulumi.Input<String?>? learningRateScheduler;

  /// Name of the model to use for training.
  /// For more information on the available models please visit the official documentation:
  /// https://docs.microsoft.com/en-us/azure/machine-learning/how-to-auto-train-image-models.
  final pulumi.Input<String?>? modelName;

  /// Value of momentum when optimizer is 'sgd'. Must be a float in the range [0, 1].
  final pulumi.Input<double?>? momentum;

  /// Enable nesterov when optimizer is 'sgd'.
  final pulumi.Input<bool?>? nesterov;

  /// Number of training epochs. Must be a positive integer.
  final pulumi.Input<int?>? numberOfEpochs;

  /// Number of data loader workers. Must be a non-negative integer.
  final pulumi.Input<int?>? numberOfWorkers;

  /// Stochastic optimizer for image models.
  final pulumi.Input<String?>? optimizer;

  /// Random seed to be used when using deterministic training.
  final pulumi.Input<int?>? randomSeed;

  /// Value of gamma when learning rate scheduler is 'step'. Must be a float in the range [0, 1].
  final pulumi.Input<double?>? stepLRGamma;

  /// Value of step size when learning rate scheduler is 'step'. Must be a positive integer.
  final pulumi.Input<int?>? stepLRStepSize;

  /// Training batch size. Must be a positive integer.
  final pulumi.Input<int?>? trainingBatchSize;

  /// Image crop size that is input to the neural network for the training dataset. Must be a positive integer.
  final pulumi.Input<int?>? trainingCropSize;

  /// Validation batch size. Must be a positive integer.
  final pulumi.Input<int?>? validationBatchSize;

  /// Image crop size that is input to the neural network for the validation dataset. Must be a positive integer.
  final pulumi.Input<int?>? validationCropSize;

  /// Image size to which to resize before cropping for validation dataset. Must be a positive integer.
  final pulumi.Input<int?>? validationResizeSize;

  /// Value of cosine cycle when learning rate scheduler is 'warmup_cosine'. Must be a float in the range [0, 1].
  final pulumi.Input<double?>? warmupCosineLRCycles;

  /// Value of warmup epochs when learning rate scheduler is 'warmup_cosine'. Must be a positive integer.
  final pulumi.Input<int?>? warmupCosineLRWarmupEpochs;

  /// Value of weight decay when optimizer is 'sgd', 'adam', or 'adamw'. Must be a float in the range[0, 1].
  final pulumi.Input<double?>? weightDecay;

  /// Weighted loss. The accepted values are 0 for no weighted loss.
  /// 1 for weighted loss with sqrt.(class_weights). 2 for weighted loss with class_weights. Must be 0 or 1 or 2.
  final pulumi.Input<int?>? weightedLoss;

  /// Creates a new [ImageModelSettingsClassificationResponse].
  /// [advancedSettings] Settings for advanced scenarios.
  /// [amsGradient] Enable AMSGrad when optimizer is 'adam' or 'adamw'.
  /// [augmentations] Settings for using Augmentations.
  /// [beta1] Value of 'beta1' when optimizer is 'adam' or 'adamw'. Must be a float in the range [0, 1].
  /// [beta2] Value of 'beta2' when optimizer is 'adam' or 'adamw'. Must be a float in the range [0, 1].
  /// [checkpointFrequency] Frequency to store model checkpoints. Must be a positive integer.
  /// [checkpointModel] The pretrained checkpoint model for incremental training.
  /// [checkpointRunId] The id of a previous run that has a pretrained checkpoint for incremental training.
  /// [distributed] Whether to use distributed training.
  /// [earlyStopping] Enable early stopping logic during training.
  /// [earlyStoppingDelay] Minimum number of epochs or validation evaluations to wait before primary metric improvement
  /// [earlyStoppingPatience] Minimum number of epochs or validation evaluations with no primary metric improvement before
  /// [enableOnnxNormalization] Enable normalization when exporting ONNX model.
  /// [evaluationFrequency] Frequency to evaluate validation dataset to get metric scores. Must be a positive integer.
  /// [gradientAccumulationStep] Gradient accumulation means running a configured number of "GradAccumulationStep" steps without
  /// [layersToFreeze] Number of layers to freeze for the model. Must be a positive integer.
  /// [learningRate] Initial learning rate. Must be a float in the range [0, 1].
  /// [learningRateScheduler] Learning rate scheduler enum.
  /// [modelName] Name of the model to use for training.
  /// [momentum] Value of momentum when optimizer is 'sgd'. Must be a float in the range [0, 1].
  /// [nesterov] Enable nesterov when optimizer is 'sgd'.
  /// [numberOfEpochs] Number of training epochs. Must be a positive integer.
  /// [numberOfWorkers] Number of data loader workers. Must be a non-negative integer.
  /// [optimizer] Stochastic optimizer for image models.
  /// [randomSeed] Random seed to be used when using deterministic training.
  /// [stepLRGamma] Value of gamma when learning rate scheduler is 'step'. Must be a float in the range [0, 1].
  /// [stepLRStepSize] Value of step size when learning rate scheduler is 'step'. Must be a positive integer.
  /// [trainingBatchSize] Training batch size. Must be a positive integer.
  /// [trainingCropSize] Image crop size that is input to the neural network for the training dataset. Must be a positive integer.
  /// [validationBatchSize] Validation batch size. Must be a positive integer.
  /// [validationCropSize] Image crop size that is input to the neural network for the validation dataset. Must be a positive integer.
  /// [validationResizeSize] Image size to which to resize before cropping for validation dataset. Must be a positive integer.
  /// [warmupCosineLRCycles] Value of cosine cycle when learning rate scheduler is 'warmup_cosine'. Must be a float in the range [0, 1].
  /// [warmupCosineLRWarmupEpochs] Value of warmup epochs when learning rate scheduler is 'warmup_cosine'. Must be a positive integer.
  /// [weightDecay] Value of weight decay when optimizer is 'sgd', 'adam', or 'adamw'. Must be a float in the range[0, 1].
  /// [weightedLoss] Weighted loss. The accepted values are 0 for no weighted loss.
  new({
    this.advancedSettings,
    this.amsGradient,
    this.augmentations,
    this.beta1,
    this.beta2,
    this.checkpointFrequency,
    this.checkpointModel,
    this.checkpointRunId,
    this.distributed,
    this.earlyStopping,
    this.earlyStoppingDelay,
    this.earlyStoppingPatience,
    this.enableOnnxNormalization,
    this.evaluationFrequency,
    this.gradientAccumulationStep,
    this.layersToFreeze,
    this.learningRate,
    pulumi.Input<String?>? learningRateScheduler,
    this.modelName,
    this.momentum,
    this.nesterov,
    this.numberOfEpochs,
    this.numberOfWorkers,
    pulumi.Input<String?>? optimizer,
    this.randomSeed,
    this.stepLRGamma,
    this.stepLRStepSize,
    this.trainingBatchSize,
    this.trainingCropSize,
    this.validationBatchSize,
    this.validationCropSize,
    this.validationResizeSize,
    this.warmupCosineLRCycles,
    this.warmupCosineLRWarmupEpochs,
    this.weightDecay,
    this.weightedLoss,
  }) : learningRateScheduler =
           learningRateScheduler ?? pulumi.Input.fromValue('None'),
       optimizer = optimizer ?? pulumi.Input.fromValue('None');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'advancedSettings': ?advancedSettings,
      'amsGradient': ?amsGradient,
      'augmentations': ?augmentations,
      'beta1': ?beta1,
      'beta2': ?beta2,
      'checkpointFrequency': ?checkpointFrequency,
      'checkpointModel':
          ?pulumi.Input.mapOptionalInputValue<
            MLFlowModelJobInputResponse,
            Map<String, dynamic>
          >(checkpointModel, (value) => value.toMap()),
      'checkpointRunId': ?checkpointRunId,
      'distributed': ?distributed,
      'earlyStopping': ?earlyStopping,
      'earlyStoppingDelay': ?earlyStoppingDelay,
      'earlyStoppingPatience': ?earlyStoppingPatience,
      'enableOnnxNormalization': ?enableOnnxNormalization,
      'evaluationFrequency': ?evaluationFrequency,
      'gradientAccumulationStep': ?gradientAccumulationStep,
      'layersToFreeze': ?layersToFreeze,
      'learningRate': ?learningRate,
      'learningRateScheduler': ?learningRateScheduler,
      'modelName': ?modelName,
      'momentum': ?momentum,
      'nesterov': ?nesterov,
      'numberOfEpochs': ?numberOfEpochs,
      'numberOfWorkers': ?numberOfWorkers,
      'optimizer': ?optimizer,
      'randomSeed': ?randomSeed,
      'stepLRGamma': ?stepLRGamma,
      'stepLRStepSize': ?stepLRStepSize,
      'trainingBatchSize': ?trainingBatchSize,
      'trainingCropSize': ?trainingCropSize,
      'validationBatchSize': ?validationBatchSize,
      'validationCropSize': ?validationCropSize,
      'validationResizeSize': ?validationResizeSize,
      'warmupCosineLRCycles': ?warmupCosineLRCycles,
      'warmupCosineLRWarmupEpochs': ?warmupCosineLRWarmupEpochs,
      'weightDecay': ?weightDecay,
      'weightedLoss': ?weightedLoss,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      advancedSettings: pulumi.decodeOptionalInput(
        map['advancedSettings'],
        pulumi.decodeString,
      ),
      amsGradient: pulumi.decodeOptionalInput(
        map['amsGradient'],
        pulumi.decodeBool,
      ),
      augmentations: pulumi.decodeOptionalInput(
        map['augmentations'],
        pulumi.decodeString,
      ),
      beta1: pulumi.decodeOptionalInput(map['beta1'], pulumi.decodeNumber),
      beta2: pulumi.decodeOptionalInput(map['beta2'], pulumi.decodeNumber),
      checkpointFrequency: pulumi.decodeOptionalInput(
        map['checkpointFrequency'],
        pulumi.decodeInt,
      ),
      checkpointModel: pulumi.decodeOptionalObjectInput(
        map['checkpointModel'],
        MLFlowModelJobInputResponse.fromMap,
      ),
      checkpointRunId: pulumi.decodeOptionalInput(
        map['checkpointRunId'],
        pulumi.decodeString,
      ),
      distributed: pulumi.decodeOptionalInput(
        map['distributed'],
        pulumi.decodeBool,
      ),
      earlyStopping: pulumi.decodeOptionalInput(
        map['earlyStopping'],
        pulumi.decodeBool,
      ),
      earlyStoppingDelay: pulumi.decodeOptionalInput(
        map['earlyStoppingDelay'],
        pulumi.decodeInt,
      ),
      earlyStoppingPatience: pulumi.decodeOptionalInput(
        map['earlyStoppingPatience'],
        pulumi.decodeInt,
      ),
      enableOnnxNormalization: pulumi.decodeOptionalInput(
        map['enableOnnxNormalization'],
        pulumi.decodeBool,
      ),
      evaluationFrequency: pulumi.decodeOptionalInput(
        map['evaluationFrequency'],
        pulumi.decodeInt,
      ),
      gradientAccumulationStep: pulumi.decodeOptionalInput(
        map['gradientAccumulationStep'],
        pulumi.decodeInt,
      ),
      layersToFreeze: pulumi.decodeOptionalInput(
        map['layersToFreeze'],
        pulumi.decodeInt,
      ),
      learningRate: pulumi.decodeOptionalInput(
        map['learningRate'],
        pulumi.decodeNumber,
      ),
      learningRateScheduler: pulumi.decodeOptionalInput(
        map['learningRateScheduler'],
        pulumi.decodeString,
      ),
      modelName: pulumi.decodeOptionalInput(
        map['modelName'],
        pulumi.decodeString,
      ),
      momentum: pulumi.decodeOptionalInput(
        map['momentum'],
        pulumi.decodeNumber,
      ),
      nesterov: pulumi.decodeOptionalInput(map['nesterov'], pulumi.decodeBool),
      numberOfEpochs: pulumi.decodeOptionalInput(
        map['numberOfEpochs'],
        pulumi.decodeInt,
      ),
      numberOfWorkers: pulumi.decodeOptionalInput(
        map['numberOfWorkers'],
        pulumi.decodeInt,
      ),
      optimizer: pulumi.decodeOptionalInput(
        map['optimizer'],
        pulumi.decodeString,
      ),
      randomSeed: pulumi.decodeOptionalInput(
        map['randomSeed'],
        pulumi.decodeInt,
      ),
      stepLRGamma: pulumi.decodeOptionalInput(
        map['stepLRGamma'],
        pulumi.decodeNumber,
      ),
      stepLRStepSize: pulumi.decodeOptionalInput(
        map['stepLRStepSize'],
        pulumi.decodeInt,
      ),
      trainingBatchSize: pulumi.decodeOptionalInput(
        map['trainingBatchSize'],
        pulumi.decodeInt,
      ),
      trainingCropSize: pulumi.decodeOptionalInput(
        map['trainingCropSize'],
        pulumi.decodeInt,
      ),
      validationBatchSize: pulumi.decodeOptionalInput(
        map['validationBatchSize'],
        pulumi.decodeInt,
      ),
      validationCropSize: pulumi.decodeOptionalInput(
        map['validationCropSize'],
        pulumi.decodeInt,
      ),
      validationResizeSize: pulumi.decodeOptionalInput(
        map['validationResizeSize'],
        pulumi.decodeInt,
      ),
      warmupCosineLRCycles: pulumi.decodeOptionalInput(
        map['warmupCosineLRCycles'],
        pulumi.decodeNumber,
      ),
      warmupCosineLRWarmupEpochs: pulumi.decodeOptionalInput(
        map['warmupCosineLRWarmupEpochs'],
        pulumi.decodeInt,
      ),
      weightDecay: pulumi.decodeOptionalInput(
        map['weightDecay'],
        pulumi.decodeNumber,
      ),
      weightedLoss: pulumi.decodeOptionalInput(
        map['weightedLoss'],
        pulumi.decodeInt,
      ),
    );
  }
}
