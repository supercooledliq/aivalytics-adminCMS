import { NavLink, Route, Routes } from "react-router-dom";

import { OverviewPage } from "./pages/OverviewPage";
import { QuestionBankPage } from "./pages/QuestionBankPage";
import { TaxonomyPage } from "./pages/TaxonomyPage";
import { TestsPage } from "./pages/TestsPage";
import { ProgrammingProblemsPage } from "./pages/ProgrammingProblemsPage";
import { BatchesPage } from "./pages/BatchesPage";

const links = [
  { to: "/", label: "Overview" },
  { to: "/taxonomy", label: "Taxonomy" },
  { to: "/batches", label: "Batches" },
  { to: "/questions", label: "Question Bank" },
  { to: "/tests", label: "Tests" },
  { to: "/programming-problems", label: "Coding Problems" },
];

export function App() {
  return (
    <div className="app-shell">
      <aside className="sidebar">
        <div className="brand">
          <h1>AiValytics</h1>
          <p>Admin CMS</p>
        </div>
        <nav className="nav">
          {links.map((link) => (
            <NavLink
              key={link.to}
              to={link.to}
              end={link.to === "/"}
              className={({ isActive }) => (isActive ? "nav-link active" : "nav-link")}
            >
              {link.label}
            </NavLink>
          ))}
        </nav>
      </aside>
      <main className="content">
        <Routes>
          <Route path="/" element={<OverviewPage />} />
          <Route path="/taxonomy" element={<TaxonomyPage />} />
          <Route path="/batches" element={<BatchesPage />} />
          <Route path="/batches/:collegeId" element={<BatchesPage />} />
          <Route path="/questions" element={<QuestionBankPage />} />
          <Route path="/tests" element={<TestsPage />} />
          <Route path="/programming-problems" element={<ProgrammingProblemsPage />} />
        </Routes>
      </main>
    </div>
  );
}
