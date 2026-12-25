// QleeboOzoneStudio.swift — Whole-Project Standalone Swift Port (AVFoundation + Accelerate + SwiftUI)
// Exported from QLEEBO Ozone (56 project modules) | Swift Mode: swift_6_strict

import Foundation
import AVFoundation
import Accelerate

public struct ProjectModule: Identifiable, Codable, Hashable, Sendable {
    public var id: String { filepath }
    public let filepath: String
    public let category: String
    public let summary: String
}

public struct QleeboDspParameters: Codable, Hashable, Sendable {
    public var targetGenre: String = "Modern Club / Electronic"
    public var inputTrimDb: Double = 0.5
    public var monoMakerHz: Double = 135
    public var lowMidMudCutDb: Double = -2.2
    public var presenceBoostDb: Double = 1.5
    public var deHarshDb: Double = -3.8
    public var deEssDb: Double = -2.5
    public var ringingHz: Double = 2400
    public var ringingCutDb: Double = 0
    public var transientSnapDb: Double = 1.2
    public var ultrasonicAirDb: Double = 2.4
    public var highWidth: Double = 1.28
    public var compressorThresholdDb: Double = -12.5
    public var compressorRatio: Double = 2.2
    public var analogSaturationDrive: Double = 24
    public var limiterCeilingDb: Double = -1

    public init() {}
}

@MainActor
public final class QleeboMasteringEngine: ObservableObject {
    @Published public var parameters = QleeboDspParameters()
    @Published public private(set) var isPlaying = false
    @Published public private(set) var isPinkNoiseActive = false

    public let catalog: [ProjectModule] = [
        ProjectModule(filepath: "autonomousRunnerEngine.ts", category: "Engine", summary: "Autonomous Headless Runner (OpenHands / Aider 4-Step Cycle): Telemetry Ingestion -> Scoped Branching -> Verification Gatekeeper -> PR Creation & 3-Strike Logging."),
        ProjectModule(filepath: "autonomousRunnerView.tsx", category: "View", summary: "Interactive Autonomous Runner dashboard, CLI terminal, Pull Request tracker, and markdown document viewers."),
        ProjectModule(filepath: "advancedQualityAuditor.ts", category: "Engine", summary: "Deterministic Property-Based Fuzzing (fast-check), LLM-as-a-Judge Chat Evals, and Playwright Audio State Assertions."),
        ProjectModule(filepath: "artificialTestEngine.ts", category: "Engine", summary: "Google DeepMind-grade Artificial Test Engine with Triple Oracle, Gate Torture, and 7-Level Verification Suite."),
        ProjectModule(filepath: "artificialTestView.tsx", category: "View", summary: "Interactive Artificial Test Engine dashboard, Triple Oracle visualizer, Circuit Breaker, and Handoff Log viewer."),
        ProjectModule(filepath: "HANDOFF_LOG.md", category: "Config", summary: "Chronological handoff log detailing what has been done, what has not been done, and mathematical proofs."),
        ProjectModule(filepath: "main.tsx", category: "Core", summary: "Main workstation application, Web Audio graph router, and master transport console."),
        ProjectModule(filepath: "testSuite100Engine.ts", category: "Engine", summary: "100 pro-audio plugin benchmarks across 10 domains with autonomous self-learning feedback loop."),
        ProjectModule(filepath: "testSuite100View.tsx", category: "View", summary: "Interactive 100-test pro-audio QA studio interface with domain filters and auto-remediation."),
        ProjectModule(filepath: "signalChainInspector.tsx", category: "View", summary: "Behind-the-scenes real-time signal flow & headroom inspector across all 8 mastering stages."),
        ProjectModule(filepath: "ddspLatentEngine.ts", category: "Engine", summary: "DeepMind DDSP harmonic oscillator fitter, 2D latent space trajectory morphing, and dataset curation engine."),
        ProjectModule(filepath: "ddspLatentView.tsx", category: "View", summary: "Interactive DDSP harmonic decomposition, 2D manifold trajectory pad, and audio dataset curation UI."),
        ProjectModule(filepath: "precisionDspEngine.ts", category: "Engine", summary: "Velvet noise convolution, all-pass phase dispersion, tilt ADAA saturation, and minimum-phase cepstrum solver."),
        ProjectModule(filepath: "precisionDspView.tsx", category: "View", summary: "Interactive DeepMind & Master DSP engineering laboratory interface."),
        ProjectModule(filepath: "signalPriorityEngine.ts", category: "Engine", summary: "Non-negotiable 8-tier physical signal priority hierarchy and 3 deadly audio sins risk analyzer."),
        ProjectModule(filepath: "signalPriorityView.tsx", category: "View", summary: "Interactive 200-IQ unbreakable DAW execution hierarchy and anti-flaw studio interface."),
        ProjectModule(filepath: "goldenReference.ts", category: "Engine", summary: "Universal psychoacoustic target curves and 24 Bark critical band engine."),
        ProjectModule(filepath: "evolutionaryEngine.ts", category: "Engine", summary: "16-candidate genetic mastering tournament engine & personal taste memory."),
        ProjectModule(filepath: "renderEngine.ts", category: "Engine", summary: "Complete 10-stage dynamic signal architecture and ADAA wave shaper."),
        ProjectModule(filepath: "audioAnalysis.ts", category: "Engine", summary: "Psychoacoustic analysis engine: LUFS, True Peak, Crest, and Tri-Band stereo phase."),
        ProjectModule(filepath: "multibandImager.ts", category: "Engine", summary: "Tri-Band stereo width processor with sub-mono maker (<135Hz) and Bricasti M7 FDN."),
        ProjectModule(filepath: "dynamicEqEngine.ts", category: "Engine", summary: "24-step precision dynamic EQ engine with Bark scale target matching."),
        ProjectModule(filepath: "spectralRepairEngine.ts", category: "Engine", summary: "Surgical de-clip, integer harmonic de-hum, Soothe2 resonance suppressor, and electric physics."),
        ProjectModule(filepath: "neuralArchitectureEngine.ts", category: "Engine", summary: "4096x autoencoder, DiT, Mamba-2 SSM-MoE, and MVSEP source separation definitions."),
        ProjectModule(filepath: "mixPrepEngine.ts", category: "Engine", summary: "Autocorrelation key detection, 50-150Hz conflict alerts, and 3-mode sidechain."),
        ProjectModule(filepath: "masterFinalizerEngine.ts", category: "Engine", summary: "5-stage master finalizer, continuous club loudness (-14 to -7 LUFS), and emotional arc."),
        ProjectModule(filepath: "modalMembraneEngine.ts", category: "Engine", summary: "2D circular membrane physical modeling with Bessel eigenmodes J_m(alpha_mn * r)."),
        ProjectModule(filepath: "aiAutoMasterEngine.ts", category: "Engine", summary: "Autonomous AI pre-mastering, universal device translation, and calibrated Flow prompts."),
        ProjectModule(filepath: "zipExporter.ts", category: "Core", summary: "Pure-TypeScript in-browser ZIP & project exporter (zero external dependencies)."),
        ProjectModule(filepath: "debugPanel.tsx", category: "View", summary: "Offline 4s 440Hz sine test debug panel and RMS verification harness."),
        ProjectModule(filepath: "audioAnalysisView.tsx", category: "View", summary: "Deep psychoacoustic analysis UI with 24-Bark spectrum and diagnostic recommendations."),
        ProjectModule(filepath: "multibandImagerView.tsx", category: "View", summary: "Tri-band stereo width controller with crossover filters and Bricasti early cavity."),
        ProjectModule(filepath: "dynamicEqView.tsx", category: "View", summary: "24-step dynamic EQ matrix grid selector and per-band parameter inspector."),
        ProjectModule(filepath: "spectralRepairView.tsx", category: "View", summary: "Spectral repair suite: de-clip, de-hum, dynamic resonance suppressor, and Chebyshev harmonics."),
        ProjectModule(filepath: "neuralArchitectureView.tsx", category: "View", summary: "DiT generation console, 4096x patch tokenizer HUD, and 4-stem multitrack player."),
        ProjectModule(filepath: "mixPrepView.tsx", category: "View", summary: "Mix prep brain UI: key detector, 50-150Hz conflict alerts, and 16-band masking map."),
        ProjectModule(filepath: "masterFinalizerView.tsx", category: "View", summary: "Master finalizer interface with Sony-Ready (-14 LUFS) and Festival-Loud (-7.2 LUFS) macros."),
        ProjectModule(filepath: "modalMembraneView.tsx", category: "View", summary: "2D circular membrane physical modeling interface with interactive strike canvas."),
        ProjectModule(filepath: "profiles/golden-curves.json", category: "Profile", summary: "Psychoacoustic target energy JSON curves across 24 Bark critical bands."),
        ProjectModule(filepath: "README.md", category: "Config", summary: "Complete project documentation, architecture overview, and usage instructions."),
        ProjectModule(filepath: "package.json", category: "Config", summary: "NPM package definition and dependencies for the QLEEBO Ozone suite."),
        ProjectModule(filepath: "autoPilotHud.tsx", category: "View", summary: "Zero-click autonomous pipeline HUD, RMS/Markdown audit drawer, and 1-click full ZIP download."),
        ProjectModule(filepath: "autoAuditAndFixEngine.ts", category: "Engine", summary: "Automated function, offline RMS, and Markdown syntax auto-correction engine."),
        ProjectModule(filepath: "ragBlueprintEngine.ts", category: "Engine", summary: "Universal multi-file & recursive PKZIP hierarchical RAG blueprint engine with 10x endurance & log auto-correct."),
        ProjectModule(filepath: "ragExportGenerators.ts", category: "Engine", summary: "Code & chunk classifier, interactive single-file HTML5 website converter, and Swift 5.10/6 code generator."),
        ProjectModule(filepath: "ragBlueprintView.tsx", category: "View", summary: "Interactive RAG Blueprint ingestor, context search, reassembly tester, HTML website & Swift code exporter."),
        ProjectModule(filepath: "wholeProjectExporter.ts", category: "Engine", summary: "Whole-project standalone HTML5 Web Audio studio converter and SwiftUI/AVFoundation Swift exporter."),
        ProjectModule(filepath: "epicVocalTimbreEngine.ts", category: "Engine", summary: "BPM onset detector, adaptive stereo width rules, pink-noise skeleton matcher, vocal de-click/de-ess/ringing scanner, and formant vocoder resynthesizer."),
        ProjectModule(filepath: "epicVocalTimbreView.tsx", category: "View", summary: "Interactive Epic Master, Vocal Smoothing, Pink Skeleton, and Timbre Resynthesizer console."),
        ProjectModule(filepath: "masterGraph.ts", category: "Engine", summary: "Unified live AudioContext & OfflineAudioContext deterministic mastering graph."),
        ProjectModule(filepath: "sharedDspCore.ts", category: "Core", summary: "Canonical shared mulberry32 PRNG, 16/24-bit WAV encoder, WebCrypto SHA-256 digest, and DC/sub-mono buffer invariant verifier."),
        ProjectModule(filepath: "masteringGraph.ts", category: "Engine", summary: "Legacy duplicate graph (unused at runtime; retained for reference only)."),
        ProjectModule(filepath: "dspAuditSuite.ts", category: "Engine", summary: "5-test mathematical Web Audio & Offline WAV parity audit suite."),
        ProjectModule(filepath: "dspAuditView.tsx", category: "View", summary: "Live Signal Audit UI for verifying DSP node routing, EQ FFT, M/S sub-mono, and WAV parity."),
        ProjectModule(filepath: "dspMathProofEngine.ts", category: "Engine", summary: "Differential offline A/B mathematical DSP proof suite."),
        ProjectModule(filepath: "projectBundle.ts", category: "Core", summary: "Complete project file registry, CRC32 manifest builder, and PKZIP 2.0 exporter.")
    ]

    private let engine = AVAudioEngine()
    private let player = AVAudioPlayerNode()
    private let eq = AVAudioUnitEQ(numberOfBands: 7)
    private var pinkSourceNode: AVAudioSourceNode?

    public init() {
        setupGraph()
        applyParameters(parameters)
    }

    private func setupGraph() {
        engine.attach(player)
        engine.attach(eq)
        let format = AVAudioFormat(standardFormatWithSampleRate: 48_000, channels: 2)!
        engine.connect(player, to: eq, format: format)
        engine.connect(eq, to: engine.mainMixerNode, format: format)
    }

    public func applyParameters(_ p: QleeboDspParameters) {
        let specs: [(AVAudioUnitEQFilterType, Float, Float, Float)] = [
            (.highPass, 12.0, 0.707, 0.0),
            (.parametric, 320.0, 1.4, Float(p.lowMidMudCutDb)),
            (.parametric, 3800.0, 1.0, Float(p.presenceBoostDb)),
            (.parametric, 4800.0, 2.2, Float(p.deHarshDb)),
            (.parametric, 7200.0, 2.8, Float(p.deEssDb)),
            (.parametric, Float(p.ringingHz), 10.0, Float(p.ringingCutDb)),
            (.highShelf, 10_000.0, 0.707, Float(p.ultrasonicAirDb))
        ]
        for (idx, spec) in specs.enumerated() where idx < eq.bands.count {
            let band = eq.bands[idx]
            band.filterType = spec.0
            band.frequency = spec.1
            band.bandwidth = max(0.05, 1.4 / spec.2)
            band.gain = spec.3
            band.bypass = false
        }
        eq.globalGain = Float(p.inputTrimDb)
    }

    public func processStereoBufferInPlace(_ buffer: AVAudioPCMBuffer) {
        guard let ch = buffer.floatChannelData, buffer.format.channelCount >= 2 else { return }
        let n = Int(buffer.frameLength)
        let sr = buffer.format.sampleRate
        let alpha = Float(min(0.25, (2.0 * Double.pi * parameters.monoMakerHz) / sr))
        let ceiling = Float(pow(10.0, parameters.limiterCeilingDb / 20.0))
        let drive = Float(1.0 + parameters.analogSaturationDrive * 0.05)
        let widthH = Float(parameters.highWidth)
        var lpSide: Float = 0

        for i in 0..<n {
            let l = ch[0][i], r = ch[1][i]
            let mid = 0.5 * (l + r), side = 0.5 * (l - r)
            lpSide += alpha * (side - lpSide)
            let highSide = (side - lpSide) * widthH
            ch[0][i] = max(-ceiling, min(ceiling, tanhf((mid + highSide) * drive)))
            ch[1][i] = max(-ceiling, min(ceiling, tanhf((mid - highSide) * drive)))
        }
    }

    public static func detectBpm(samples: [Float], sampleRate: Double) -> Double {
        let hop = max(256, Int(sampleRate * 0.01))
        let envRate = sampleRate / Double(hop)
        let frames = min(3000, samples.count / hop)
        guard frames > 64 else { return 120.0 }
        var onset = [Float](repeating: 0, count: frames)
        var prev: Float = 0
        for f in 0..<frames {
            let start = f * hop
            var sumSq: Float = 0
            vDSP_svesq(Array(samples[start..<start + hop]), 1, &sumSq, vDSP_Length(hop))
            let rms = sqrtf(sumSq / Float(hop))
            onset[f] = max(0, rms - prev)
            prev = rms * 0.85 + prev * 0.15
        }
        let minLag = max(4, Int((60.0 / 185.0) * envRate))
        let maxLag = min(frames - 2, Int((60.0 / 65.0) * envRate))
        var bestLag = Int((60.0 / 120.0) * envRate)
        var bestScore: Float = -1
        for lag in minLag...maxLag {
            var acc: Float = 0
            let limit = frames - lag
            for i in 0..<limit { acc += onset[i] * onset[i + lag] }
            let score = acc / Float(max(1, limit))
            if score > bestScore { bestScore = score; bestLag = lag }
        }
        return (60.0 * envRate) / Double(bestLag)
    }

    public func togglePlayback() {
        if isPlaying {
            player.stop(); engine.stop(); isPlaying = false; return
        }
        let sr = 48_000.0
        let fmt = AVAudioFormat(standardFormatWithSampleRate: sr, channels: 2)!
        let buf = AVAudioPCMBuffer(pcmFormat: fmt, frameCapacity: AVAudioFrameCount(sr * 2))!
        buf.frameLength = buf.frameCapacity
        if let ch = buf.floatChannelData {
            for i in 0..<Int(buf.frameLength) {
                let t = Double(i) / sr
                let s = Float(0.35 * sin(2.0 * .pi * 55.0 * t) + 0.22 * sin(2.0 * .pi * 440.0 * t))
                ch[0][i] = s; ch[1][i] = s * 0.96
            }
        }
        processStereoBufferInPlace(buf)
        try? engine.start()
        player.scheduleBuffer(buf, at: nil, options: .loops)
        player.play()
        isPlaying = true
    }

    public func togglePinkReference() {
        if let node = pinkSourceNode {
            engine.detach(node); pinkSourceNode = nil; isPinkNoiseActive = false; return
        }
        var b0: Float = 0, b1: Float = 0, b2: Float = 0
        let src = AVAudioSourceNode { _, _, frameCount, audioBufferList -> OSStatus in
            let abl = UnsafeMutableAudioBufferListPointer(audioBufferList)
            for frame in 0..<Int(frameCount) {
                let w = Float.random(in: -1...1)
                b0 = 0.99765 * b0 + w * 0.0990460
                b1 = 0.96300 * b1 + w * 0.2965164
                b2 = 0.57000 * b2 + w * 1.0526913
                let pink = (b0 + b1 + b2 + w * 0.1848) * 0.04
                for buf in abl {
                    buf.mData?.assumingMemoryBound(to: Float.self)[frame] = pink
                }
            }
            return noErr
        }
        let fmt = AVAudioFormat(standardFormatWithSampleRate: 48_000, channels: 2)!
        engine.attach(src); engine.connect(src, to: engine.mainMixerNode, format: fmt)
        try? engine.start()
        pinkSourceNode = src; isPinkNoiseActive = true
    }
}

import SwiftUI

@MainActor
public struct QleeboOzoneStudioView: View {
    @StateObject private var engine = QleeboMasteringEngine()

    public init() {}

    public var body: some View {
        NavigationSplitView {
            List {
                Section("Mastering DSP Parameters") {
                    LabeledContent("Target Genre", value: engine.parameters.targetGenre)
                    SliderRow(title: "Input Trim (dB)", value: $engine.parameters.inputTrimDb, range: -12...12)
                    SliderRow(title: "Sub-Mono Crossover (Hz)", value: $engine.parameters.monoMakerHz, range: 40...240)
                    SliderRow(title: "320 Hz Mud Cut (dB)", value: $engine.parameters.lowMidMudCutDb, range: -6...3)
                    SliderRow(title: "3.8 kHz Presence (dB)", value: $engine.parameters.presenceBoostDb, range: -3...6)
                    SliderRow(title: "7.2 kHz De-Ess (dB)", value: $engine.parameters.deEssDb, range: -12...0)
                    SliderRow(title: "Ringing Q=10 Notch (dB)", value: $engine.parameters.ringingCutDb, range: -12...0)
                    SliderRow(title: "10 kHz Air Shelf (dB)", value: $engine.parameters.ultrasonicAirDb, range: -2...6)
                    SliderRow(title: "Limiter Ceiling (dBTP)", value: $engine.parameters.limiterCeilingDb, range: -3 ... -0.1)
                }
                Section("Transport & Pink Reference") {
                    Button(engine.isPlaying ? "Stop Engine" : "Start AVAudioEngine") {
                        engine.togglePlayback()
                    }
                    Button(engine.isPinkNoiseActive ? "Stop 1/f Pink Ref" : "Audition 1/f Pink Ref") {
                        engine.togglePinkReference()
                    }
                }
            }
            .navigationTitle("QLEEBO Ozone")
        } detail: {
            List(engine.catalog) { mod in
                VStack(alignment: .leading, spacing: 4) {
                    Text(mod.filepath).font(.headline)
                    Text("\(mod.category) · \(mod.summary)").font(.caption).foregroundStyle(.secondary)
                }
            }
            .navigationTitle("Catalog (\(engine.catalog.count) Modules)")
        }
        .onChange(of: engine.parameters) { _, newParams in
            engine.applyParameters(newParams)
        }
    }
}

private struct SliderRow: View {
    let title: String
    @Binding var value: Double
    let range: ClosedRange<Double>

    var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            HStack {
                Text(title).font(.caption)
                Spacer()
                Text(String(format: "%.2f", value)).font(.caption.monospacedDigit())
            }
            Slider(value: $value, in: range)
        }
    }
}
