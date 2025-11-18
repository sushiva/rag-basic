#!/bin/bash

echo "🚀 Setting up RAG Repositories"
echo "==============================="
echo ""
echo "Creating:"
echo "  📦 rag-basic      - Clean, minimal RAG implementation"
echo "  📊 rag-evaluated  - Full evaluation framework + metrics"
echo ""

read -p "Continue? (y/n) " -n 1 -r
echo
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "Cancelled."
    exit 1
fi

cd ~/portfolio-project

# ============================================
# STEP 1: Rename current to rag-basic
# ============================================
echo ""
echo "📦 Step 1: Creating rag-basic (current clean version)..."

if [ -d "rag-case-study" ]; then
    # Commit any uncommitted changes
    cd rag-case-study
    git add .
    git commit -m "Final commit before rename to rag-basic" 2>/dev/null || true
    cd ..
    
    # Rename
    mv rag-case-study rag-basic
    echo "✅ Renamed rag-case-study → rag-basic"
else
    echo "❌ Error: rag-case-study directory not found"
    exit 1
fi

# ============================================
# STEP 2: Create rag-evaluated from backup
# ============================================
echo ""
echo "📊 Step 2: Creating rag-evaluated (with evaluation)..."

# Clone rag-basic
cp -r rag-basic rag-evaluated
cd rag-evaluated

# Find backup branch
echo "Finding backup branch..."
BACKUP_BRANCH=$(git branch -a | grep -E "backup.*cleanup" | tail -1 | sed 's|.*remotes/origin/||' | xargs)

if [ -z "$BACKUP_BRANCH" ]; then
    BACKUP_BRANCH=$(git branch -a | grep backup | tail -1 | sed 's|.*remotes/origin/||' | xargs)
fi

if [ -n "$BACKUP_BRANCH" ]; then
    echo "Using backup branch: $BACKUP_BRANCH"
    
    # Restore evaluation files
    echo "Restoring evaluation files..."
    git checkout $BACKUP_BRANCH -- results/ 2>/dev/null && echo "  ✓ Restored results/"
    git checkout $BACKUP_BRANCH -- golden_data/ 2>/dev/null && echo "  ✓ Restored golden_data/"
    git checkout $BACKUP_BRANCH -- evaluator_4metrics.py 2>/dev/null && echo "  ✓ Restored evaluator_4metrics.py"
    git checkout $BACKUP_BRANCH -- src/question_generator.py 2>/dev/null && echo "  ✓ Restored src/question_generator.py"
    git checkout $BACKUP_BRANCH -- COMPREHENSIVE_CASE_STUDY_REPORT.txt 2>/dev/null && echo "  ✓ Restored report"
    
    # Restore original app.py (with evaluation displays)
    git checkout $BACKUP_BRANCH -- app.py 2>/dev/null && echo "  ✓ Restored app.py with evaluation"
    
    # Update README for evaluated version
    cat > README_UPDATE.txt << 'EOF'

## 📊 Evaluation Framework

This version includes comprehensive evaluation:

- **249 auto-generated questions** across 3 complexity levels
- **15 expert-curated questions** with 4-metric analysis
- **Retrieval Accuracy**: 77.9%
- **Semantic Similarity**: 0.787

See results in the app under "Retrieval Evaluation" and "Generation Quality" tabs.

For a simpler version without evaluation, see: [rag-basic](https://github.com/sushiva/rag-basic)
EOF
    
    cat README_UPDATE.txt >> README.md
    rm README_UPDATE.txt
    
    git add .
    git commit -m "Add full evaluation framework and results" 2>/dev/null || true
    
    echo "✅ rag-evaluated created with evaluation files"
else
    echo "⚠️  No backup branch found - rag-evaluated will be same as rag-basic"
    echo "   You'll need to manually add evaluation files later"
fi

cd ..

# ============================================
# STEP 3: Update rag-basic README
# ============================================
echo ""
echo "📝 Step 3: Updating rag-basic README..."

cd rag-basic

cat > README_UPDATE.txt << 'EOF'

## 📊 Evaluation Results

This system achieved:
- **77.9% retrieval accuracy** (tested on 249 questions)
- **0.787 semantic similarity** (15 expert queries)

*For the full evaluation framework with detailed metrics, see: [rag-evaluated](https://github.com/sushiva/rag-evaluated)*

This basic version focuses on core RAG functionality for easier understanding and experimentation.
EOF

if grep -q "Evaluation Results" README.md; then
    echo "  ℹ️  Evaluation section already in README"
else
    cat README_UPDATE.txt >> README.md
    echo "  ✓ Added evaluation results mention to README"
fi
rm README_UPDATE.txt

git add README.md
git commit -m "Update README - link to evaluated version" 2>/dev/null || true

cd ..

# ============================================
# STEP 4: Summary
# ============================================
echo ""
echo "✅ SETUP COMPLETE!"
echo "=================="
echo ""
echo "📁 Your structure:"
echo "   ~/portfolio-project/"
echo "   ├── rag-basic/        ✓ Clean, minimal version"
echo "   └── rag-evaluated/    ✓ Full evaluation + metrics"
echo ""
echo "📂 File counts:"
echo "   rag-basic:     $(find rag-basic -type f -not -path '*/\.*' | wc -l) files"
echo "   rag-evaluated: $(find rag-evaluated -type f -not -path '*/\.*' | wc -l) files"
echo ""
echo "🧪 Test both versions:"
echo "   cd ~/portfolio-project/rag-basic && streamlit run app.py"
echo "   cd ~/portfolio-project/rag-evaluated && streamlit run app.py"
echo ""
echo "📝 Next: Create GitHub repositories"
echo "===================================="
echo ""
echo "1. Go to: https://github.com/new"
echo ""
echo "2. Create first repo:"
echo "   Name: rag-basic"
echo "   Description: Clean RAG implementation from scratch - core functionality"
echo "   Public: ✓"
echo "   → Create repository"
echo ""
echo "3. Push rag-basic:"
echo "   cd ~/portfolio-project/rag-basic"
echo "   git remote set-url origin https://github.com/sushiva/rag-basic.git"
echo "   git push -u origin main"
echo ""
echo "4. Create second repo:"
echo "   Name: rag-evaluated"
echo "   Description: RAG with comprehensive evaluation framework (77.9% accuracy)"
echo "   Public: ✓"
echo "   → Create repository"
echo ""
echo "5. Push rag-evaluated:"
echo "   cd ~/portfolio-project/rag-evaluated"
echo "   git remote set-url origin https://github.com/sushiva/rag-evaluated.git"
echo "   git push -u origin main"
echo ""
echo "🎯 Portfolio presentation:"
echo "   • Show rag-basic for understanding core concepts"
echo "   • Reference rag-evaluated for metrics and validation"
echo "   • Both demonstrate different aspects of your skills"
echo ""
echo "✨ Done! You now have two complementary RAG repositories!"