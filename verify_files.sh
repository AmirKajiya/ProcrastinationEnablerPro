#!/bin/bash

# Verification Script for Procrastination Enabler Pro
# This script checks if all required files are in the correct location

echo "🔍 Verifying Procrastination Enabler Pro Files..."
echo ""

PROJECT_DIR="$HOME/Desktop/ProcrastinationEnablerPro/ProcrastinationEnablerPro"
ALL_GOOD=true

# Check main files
echo "📄 Checking Main Files..."
if [ -f "$PROJECT_DIR/ProcrastinationEnablerProApp.swift" ]; then
    echo "  ✅ ProcrastinationEnablerProApp.swift"
else
    echo "  ❌ ProcrastinationEnablerProApp.swift - MISSING"
    ALL_GOOD=false
fi

if [ -f "$PROJECT_DIR/ContentView.swift" ]; then
    echo "  ✅ ContentView.swift"
else
    echo "  ❌ ContentView.swift - MISSING"
    ALL_GOOD=false
fi

# Check Models
echo ""
echo "📁 Checking Models Folder..."
if [ -d "$PROJECT_DIR/Models" ]; then
    echo "  ✅ Models/ folder exists"
    
    if [ -f "$PROJECT_DIR/Models/TaskType.swift" ]; then
        echo "    ✅ TaskType.swift"
    else
        echo "    ❌ TaskType.swift - MISSING"
        ALL_GOOD=false
    fi
    
    if [ -f "$PROJECT_DIR/Models/ExcuseGenerator.swift" ]; then
        echo "    ✅ ExcuseGenerator.swift"
    else
        echo "    ❌ ExcuseGenerator.swift - MISSING"
        ALL_GOOD=false
    fi
    
    if [ -f "$PROJECT_DIR/Models/AutoReplyTemplate.swift" ]; then
        echo "    ✅ AutoReplyTemplate.swift"
    else
        echo "    ❌ AutoReplyTemplate.swift - MISSING"
        ALL_GOOD=false
    fi
    
    if [ -f "$PROJECT_DIR/Models/EmergencyScenario.swift" ]; then
        echo "    ✅ EmergencyScenario.swift"
    else
        echo "    ❌ EmergencyScenario.swift - MISSING"
        ALL_GOOD=false
    fi
else
    echo "  ❌ Models/ folder - MISSING"
    ALL_GOOD=false
fi

# Check Views
echo ""
echo "📁 Checking Views Folder..."
if [ -d "$PROJECT_DIR/Views" ]; then
    echo "  ✅ Views/ folder exists"
    
    if [ -f "$PROJECT_DIR/Views/ExcuseGeneratorView.swift" ]; then
        echo "    ✅ ExcuseGeneratorView.swift"
    else
        echo "    ❌ ExcuseGeneratorView.swift - MISSING"
        ALL_GOOD=false
    fi
    
    if [ -f "$PROJECT_DIR/Views/FakeProductivityTimerView.swift" ]; then
        echo "    ✅ FakeProductivityTimerView.swift"
    else
        echo "    ❌ FakeProductivityTimerView.swift - MISSING"
        ALL_GOOD=false
    fi
    
    if [ -f "$PROJECT_DIR/Views/AutoReplyView.swift" ]; then
        echo "    ✅ AutoReplyView.swift"
    else
        echo "    ❌ AutoReplyView.swift - MISSING"
        ALL_GOOD=false
    fi
    
    if [ -f "$PROJECT_DIR/Views/PanicButtonView.swift" ]; then
        echo "    ✅ PanicButtonView.swift"
    else
        echo "    ❌ PanicButtonView.swift - MISSING"
        ALL_GOOD=false
    fi
else
    echo "  ❌ Views/ folder - MISSING"
    ALL_GOOD=false
fi

# Check Assets
echo ""
echo "📁 Checking Assets..."
if [ -d "$PROJECT_DIR/Assets.xcassets" ]; then
    echo "  ✅ Assets.xcassets/ folder exists"
else
    echo "  ❌ Assets.xcassets/ folder - MISSING"
    ALL_GOOD=false
fi

# Final result
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
if [ "$ALL_GOOD" = true ]; then
    echo "✅ ALL FILES VERIFIED!"
    echo ""
    echo "🚀 You're ready to build and run!"
    echo ""
    echo "Next steps:"
    echo "1. Open Xcode: open ~/Desktop/ProcrastinationEnablerPro/ProcrastinationEnablerPro.xcodeproj"
    echo "2. Select a simulator"
    echo "3. Press ⌘R to run"
else
    echo "❌ SOME FILES ARE MISSING!"
    echo ""
    echo "Please check the missing files above."
    echo "See ADD_FILES_TO_XCODE.md for help."
fi
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
