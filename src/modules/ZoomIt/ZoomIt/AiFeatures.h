//==============================================================================
//
// AiFeatures.h
//
// Compile-time switch for everything in ZoomIt that runs a machine-learning
// model: dictation (Whisper), the webcam background (selfie segmentation) and
// microphone noise cancellation (RNNoise). This fork ships without them, so the
// code, the libraries and the models are all left out of the executable.
//
// Build with PowerToysEnableAI=true (Directory.Build.props) to bring them back;
// ..\ZoomItAi.props also selects the source files, so don't edit this default. Also included by the resource compiler.
//
//==============================================================================
#pragma once

#ifndef ZOOMIT_ENABLE_AI
#define ZOOMIT_ENABLE_AI 0
#endif
