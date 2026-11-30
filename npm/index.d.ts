declare module '@apiverve/patentclassification' {
  export interface patentclassificationOptions {
    api_key: string;
    secure?: boolean;
  }

  /**
   * Describes fields the current plan does not unlock. Locked fields arrive as null
   * in `data`; `locked_fields` names them, using dot paths for nested fields.
   * Absent when the plan unlocks everything.
   */
  export interface PremiumInfo {
    message: string;
    upgrade_url: string;
    locked_fields: string[];
  }

  export interface patentclassificationResponse {
    status: string;
    error: string | null;
    data: PatentClassificationLookupData;
    code?: number;
    premium?: PremiumInfo;
  }


  interface PatentClassificationLookupData {
      code:      null | string;
      level:     null | string;
      title:     null | string;
      patents:   number | null;
      section:   Class;
      class:     Class;
      subclass:  MainGroup;
      mainGroup: MainGroup;
      children:  any[];
  }
  
  interface Class {
      code:  null | string;
      title: null | string;
  }
  
  interface MainGroup {
      code:    null | string;
      title:   null | string;
      patents: number | null;
  }

  export default class patentclassificationWrapper {
    constructor(options: patentclassificationOptions);

    execute(callback: (error: any, data: patentclassificationResponse | null) => void): Promise<patentclassificationResponse>;
    execute(query: Record<string, any>, callback: (error: any, data: patentclassificationResponse | null) => void): Promise<patentclassificationResponse>;
    execute(query?: Record<string, any>): Promise<patentclassificationResponse>;
  }
}
