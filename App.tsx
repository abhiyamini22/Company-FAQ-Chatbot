import { Switch, Route } from "wouter";
import { queryClient } from "./lib/queryClient";
import { QueryClientProvider } from "@tanstack/react-query";
import { Toaster } from "@/components/ui/toaster";
import { TooltipProvider } from "@/components/ui/tooltip";
import { AuthProvider } from "@/lib/auth-context";
import NotFound from "@/pages/not-found";
import Home from "@/pages/home";
import AuthPage from "@/pages/auth";
import EmployeeDashboard from "@/pages/dashboard/employee";
import HRDashboard from "@/pages/dashboard/hr";

function Router() {
  return (
    <Switch>
      <Route path="/" component={Home} />
      <Route path="/auth" component={AuthPage} />
      <Route path="/dashboard/employee" component={EmployeeDashboard} />
      <Route path="/dashboard/employee/requests" component={EmployeeDashboard} />
      <Route path="/dashboard/employee/documents" component={EmployeeDashboard} />
      <Route path="/dashboard/employee/settings" component={EmployeeDashboard} />
      <Route path="/dashboard/hr" component={HRDashboard} />
      <Route path="/dashboard/hr/employees" component={HRDashboard} />
      <Route path="/dashboard/hr/knowledge-base" component={HRDashboard} />
      <Route path="/dashboard/hr/analytics" component={HRDashboard} />
      <Route path="/dashboard/hr/configuration" component={HRDashboard} />
      <Route component={NotFound} />
    </Switch>
  );
}

function App() {
  return (
    <QueryClientProvider client={queryClient}>
      <AuthProvider>
        <TooltipProvider>
          <Toaster />
          <Router />
        </TooltipProvider>
      </AuthProvider>
    </QueryClientProvider>
  );
}

export default App;