interface HealthResponse {
  status: "ok" | "error";
  dbConnected: boolean;
  timestamp: string;
}

export const onRequestGet: PagesFunction<Env> = async ({ env }) => {
  const timestamp = new Date().toISOString();
  const database = env?.DB;

  if (!database) {
    return Response.json(
      { status: "error", dbConnected: false, timestamp } satisfies HealthResponse,
      { status: 500 },
    );
  }

  try {
    const result = await database.prepare("SELECT 1 AS ok").first<{ ok: number }>();
    if (result?.ok !== 1) {
      throw new Error("D1 health check did not return the expected result");
    }

    return Response.json({
      status: "ok",
      dbConnected: true,
      timestamp,
    } satisfies HealthResponse);
  } catch (error) {
    console.error("D1 health check failed", error);
    return Response.json(
      { status: "error", dbConnected: false, timestamp } satisfies HealthResponse,
      { status: 500 },
    );
  }
};
