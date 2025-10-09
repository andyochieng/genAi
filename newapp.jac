"""
Simple Banking Assistant using Jac's byLLM feature with Gemini
This demonstrates AI integration for handling customer queries
"""

# Import the ability to use AI models
import:py from jaclang.plugin.feature {byLLM}
import:py os;

# Configure Gemini API
glob GEMINI_API_KEY = os.getenv("GEMINI_API_KEY", "AIzaSyBr6pZwumoOZJgotCQp3OZPTEKX1lfRxaI");

# Define our banking assistant object with AI capabilities
obj BankingAssistant {
    # Use byLLM to understand customer intent from natural language
    can classify_intent(user_query: str) -> str by LLM(
        model="gemini-1.5-flash",
        temperature=0.3,
        incl_info=(user_query,)
    ) {
        """Classify the banking query into: 'check_balance', 'open_account', 'reset_pin', or 'general_inquiry'."""
    }

    # Use byLLM to generate helpful responses
    can generate_response(intent: str, query: str) -> str by LLM(
        model="gemini-1.5-flash",
        temperature=0.7,
        incl_info=(intent, query)
    ) {
        """Generate a brief, friendly banking assistant response (2-3 sentences max) based on the intent and query."""
    }
}

# Main banking assistant function
can bank_assistant(user_query: str) -> dict {
    """
    Processes user queries and returns AI-generated responses
    
    Args:
        user_query: The customer's question in natural language
    
    Returns:
        A dictionary with the query, detected intent, and response
    """
    print(f"\n{'='*60}");
    print(f"Customer: {user_query}");
    print(f"{'-'*60}");
    
    # Create an instance of our AI-powered assistant
    assistant = BankingAssistant();
    
    # Step 1: Use AI to classify what the customer wants
    intent = assistant.classify_intent(user_query);
    print(f"[AI Detected Intent: {intent}]");
    
    # Step 2: Generate an appropriate response using AI
    response = assistant.generate_response(intent, user_query);
    print(f"Assistant: {response}");
    print(f"{'='*60}");
    
    # Return structured data
    return {
        "query": user_query,
        "intent": intent,
        "response": response
    };
}

# Entry point - test with sample questions
with entry {
    # Check if API key is set
    if not GEMINI_API_KEY {
        print("⚠️  Warning: GEMINI_API_KEY environment variable not set!");
        print("Please set it with: export GEMINI_API_KEY='your-api-key-here'");
        exit(1);
    }
    
    print("\n🏦 Banking Assistant Demo - Powered by Gemini AI");
    print("=" * 60);
    
    # Test queries
    test_questions = [
        "What is my account balance?",
        "How can I open a new savings account?",
        "I forgot my PIN, how do I reset it?",
        "What are your business hours?"
    ];
    
    # Process each question
    results = [];
    for question in test_questions {
        result = bank_assistant(question);
        results.append(result);
    }
    
    # Summary
    print("\n\n📊 Summary:");
    print(f"Processed {len(results)} customer queries successfully!");
    print("\nIntent Distribution:");
    for result in results {
        print(f"  • {result['intent']}: {result['query'][:40]}...");
    }
}