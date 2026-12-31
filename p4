
from owlready2 import *

onto = get_ontology("http://example.org/hr.owl")
with onto:

    class Skill(Thing):
        pass

    class TechnicalSkill(Skill):
        pass

    class SoftSkill(Skill):
        pass

    class ProgrammingSkill(TechnicalSkill):
        pass

    class JobRole(Thing):
        pass

    class Candidate(Thing):
        pass

    class hasSkill(ObjectProperty):
        domain = [Candidate]
        range = [Skill]

    class requiresSkill(ObjectProperty):
        domain = [JobRole]
        range = [Skill]

    class skillLevel(DataProperty):
        domain = [Candidate]
        range = [str]

    class requiredLevel(DataProperty):
        domain = [JobRole]
        range = [str]

    class hasName(DataProperty):
        domain = [Thing]
        range = [str]

    python_skill = ProgrammingSkill("Python")
    ml_skill = TechnicalSkill("MachineLearning")
    communication = SoftSkill("Communication")
    sql_skill = TechnicalSkill("SQL")

    synonyms = {
        "ML": "MachineLearning",
        "Machine Learning": "MachineLearning",
        "Py": "Python",
        "Communication Skills": "Communication"
    }

    def normalize(skill):
        return synonyms.get(skill, skill)
    c1 = Candidate("Candidate1")
    c1.hasName = ["Arun"]
    c1.hasSkill = [python_skill, ml_skill, sql_skill]
    c1.skillLevel = ["Advanced"]

    c2 = Candidate("Candidate2")
    c2.hasName = ["Priya"]
    c2.hasSkill = [python_skill, communication]
    c2.skillLevel = ["Intermediate"]

    c3 = Candidate("Candidate3")
    c3.hasName = ["Rahul"]
    c3.hasSkill = [ml_skill, sql_skill]
    c3.skillLevel = ["Advanced"]

    r1 = JobRole("DataScientist")
    r1.hasName = ["Data Scientist"]
    r1.requiresSkill = [python_skill, ml_skill]

    r2 = JobRole("SoftwareDeveloper")
    r2.hasName = ["Software Developer"]
    r2.requiresSkill = [python_skill, sql_skill]

    r3 = JobRole("HRExecutive")
    r3.hasName = ["HR Executive"]
    r3.requiresSkill = [communication]

with onto:
    sync_reasoner_pellet(infer_property_values=True)

print("HR SKILL MATCHING SYSTEM")

for candidate in onto.Candidate.instances():
    print("\nCandidate:", candidate.hasName[0])

    candidate_skills = set(candidate.hasSkill)

    for role in onto.JobRole.instances():

        required_skills = set(role.requiresSkill)

        if required_skills.issubset(candidate_skills):
            print("Qualified for:", role.hasName[0])
        else:
            print("Not qualified for:", role.hasName[0])

print("\nSynonym Handling:")
print("ML =", normalize("ML"))
print("Py =", normalize("Py"))
