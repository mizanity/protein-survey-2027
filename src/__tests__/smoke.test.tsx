import { render, screen } from "@testing-library/react";
import { describe, expect, it } from "vitest";
import App from "../App";

describe("App", () => {
  it("renders the milestone placeholder", () => {
    render(<App />);

    expect(
      screen.getByRole("heading", { name: "Z-DAY: THE SURVIVAL AUDIT" }),
    ).toBeInTheDocument();
    expect(
      screen.getByText("Milestone 1: Architecture Skeleton Active"),
    ).toBeInTheDocument();
  });
});
