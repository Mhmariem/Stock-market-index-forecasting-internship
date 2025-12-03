# from phi.agent import Agent
# from phi.model.groq import Groq
# from phi.tools.yfinance import YFinanceTools
# from phi.tools.duckduckgo import DuckDuckGo
# from phi.tools.calculator import Calculator


# from dotenv import load_dotenv
# load_dotenv()


# # ✅ Agent web avec modèle Groq
# web_search_agent = Agent(
#     name="Web Search Agent",
#     role="Search the web for the information",
#     model=Groq(id="llama3-70b-8192"),
#     tools=[DuckDuckGo(),Calculator()],
#     instructions=["Always include sources"],
#     show_tool_calls=True,
#     markdown=True
# )

# # ✅ Agent financier avec modèle Groq
# finance_agent = Agent(
#     name="Finance AI Agent",
#     model=Groq(id="llama3-70b-8192"),
#     tools=[
#         YFinanceTools(
#             stock_price=True,
#             analyst_recommendations=True,
#             stock_fundamentals=True,
#             company_news=True
#         ),Calculator()

#     ],
#     instructions=["Use tables to display the data"],
#     show_tool_calls=True,
#     markdown=True
# )

# # ✅ Multi agent 100% Groq
# multi_ai_agent = Agent(
#     model=Groq(id="llama3-70b-8192"),  # ✅ Ajoute ce modèle Groq pour éviter OpenAI par défaut
#     team=[web_search_agent, finance_agent],
#     instructions=["Always include sources", "Use tables to display the data"],
#     show_tool_calls=True,
#     tool_call_limit=2,
#     markdown=True
# )
# print("Model used in finance_agent:", finance_agent.model)
# print("Model used in web_search_agent:", web_search_agent.model)


# # ✅ Lancer la tâche
# multi_ai_agent.print_response(
#     "Quelles sont les meilleures actions recommandées aujourd’hui par les analystes ?"
# ,
#     stream=True
# )
from phi.agent import Agent
from phi.model.groq import Groq
from phi.tools.yfinance import YFinanceTools
from phi.tools.duckduckgo import DuckDuckGo
from phi.tools.calculator import Calculator
from phi.tools.wikipedia import WikipediaTools
from dotenv import load_dotenv

load_dotenv()

# ✅ Agent web avec Wikipedia, DuckDuckGo, Calculatrice
web_search_agent = Agent(
    name="Web Search Agent",
    role="Search the web for the information",
    model=Groq(id="llama3-70b-8192"),
    tools=[DuckDuckGo(), Calculator(), WikipediaTools()],
    instructions=["Always include sources"],
    show_tool_calls=True,
    markdown=True
)

# ✅ Agent financier avec YFinance et Calculatrice
finance_agent = Agent(
    name="Finance AI Agent",
    model=Groq(id="llama3-70b-8192"),
    tools=[
        YFinanceTools(
            stock_price=True,
            analyst_recommendations=True,
            stock_fundamentals=True,
            company_news=True
        ),
        Calculator()
    ],
    instructions=["Use tables to display the data"],
    show_tool_calls=True,
    markdown=True
)

# ✅ Agent principal multi-tâches
multi_ai_agent = Agent(
    model=Groq(id="llama3-70b-8192"),
    team=[web_search_agent, finance_agent],
    instructions=["Always include sources", "Use tables to display the data"],
    show_tool_calls=True,
    tool_call_limit=2,
    markdown=True
)

# ✅ Affichage des modèles utilisés
print("Model used in finance_agent:", finance_agent.model)
print("Model used in web_search_agent:", web_search_agent.model)

# ✅ Boucle interactive de requêtes
while True:
    user_input = input("\nPose ta question (ou tape 'exit' pour quitter) : ")

    if user_input.lower() in ["exit", "quit"]:
        print("✅ Fin de la session.")
        break

    multi_ai_agent.print_response(user_input, stream=True)
