#pragma once
#include "UI/Animated.h"

// Shown when a preview is requested but the host is not processing the track.
class HostHint : public juce::Component, public Animated
{
public:
    static const char* const text;

    HostHint();
    void setShown (bool shouldShow) { shown.setTarget (shouldShow ? 1.0f : 0.0f); }
    bool isShown() const { return shown.target > 0.5f; }
    float getAmount() const { return shown.value; }

    void paint (juce::Graphics&) override;
    bool tickAnimations (float dt) override;

private:
    cb::Anim shown;
};
