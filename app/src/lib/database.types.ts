
export type Json = string | number | boolean | null | { [key: string]: Json | undefined } | Json[]

export type Database = {
  
  "graphql_public": {
          Tables: {
            [_ in never]: never
          }
          Views: {
            [_ in never]: never
          }
          Functions: {
            "graphql":
{ Args: { "extensions"?: Json,"operationName"?: string,"query"?: string,"variables"?: Json }; Returns: Json
                           }
          }
          Enums: {
            [_ in never]: never
          }
          CompositeTypes: {
            [_ in never]: never
          }
        },"public": {
          Tables: {
            "categories": {
                  Row: {
                    "created_at": string,"description": string,"expanded_md": string,"id": string,"name": string,"shape": Database["public"]['Enums']["enum_syllable_shape"],"slug": string,"sort_order": number,"type": Database["public"]['Enums']["enum_category_type"],"updated_at": string
                  }
                  ComputedFields: never
                  Insert: {
                    "created_at"?: string,"description"?: string,"expanded_md"?: string,"id"?: string,"name": string,"shape": Database["public"]['Enums']["enum_syllable_shape"],"slug": string,"sort_order"?: number,"type": Database["public"]['Enums']["enum_category_type"],"updated_at"?: string
                  }
                  Update: {
                    "created_at"?: string,"description"?: string,"expanded_md"?: string,"id"?: string,"name"?: string,"shape"?: Database["public"]['Enums']["enum_syllable_shape"],"slug"?: string,"sort_order"?: number,"type"?: Database["public"]['Enums']["enum_category_type"],"updated_at"?: string
                  }
                  Relationships: [
                    
                  ]
                },"example_groups": {
                  Row: {
                    "created_at": string,"example_id": string,"group_id": string,"updated_at": string
                  }
                  ComputedFields: never
                  Insert: {
                    "created_at"?: string,"example_id": string,"group_id": string,"updated_at"?: string
                  }
                  Update: {
                    "created_at"?: string,"example_id"?: string,"group_id"?: string,"updated_at"?: string
                  }
                  Relationships: [
                    {
      foreignKeyName: "example_groups_example_id_fkey"
      columns: ["example_id"]
isOneToOne: false
      referencedRelation: "examples"
      referencedColumns: ["id"]
    },{
      foreignKeyName: "example_groups_group_id_fkey"
      columns: ["group_id"]
isOneToOne: false
      referencedRelation: "groups"
      referencedColumns: ["id"]
    }
                  ]
                },"examples": {
                  Row: {
                    "created_at": string,"english": string,"formula_tokens": NonNullable<Json>,"id": string,"ithkuil": string,"sort_order": number,"tokipona": string,"updated_at": string
                  }
                  ComputedFields: never
                  Insert: {
                    "created_at"?: string,"english"?: string,"formula_tokens"?: NonNullable<Json>,"id"?: string,"ithkuil"?: string,"sort_order"?: number,"tokipona"?: string,"updated_at"?: string
                  }
                  Update: {
                    "created_at"?: string,"english"?: string,"formula_tokens"?: NonNullable<Json>,"id"?: string,"ithkuil"?: string,"sort_order"?: number,"tokipona"?: string,"updated_at"?: string
                  }
                  Relationships: [
                    
                  ]
                },"groups": {
                  Row: {
                    "category_id": string,"created_at": string,"description": string,"expanded_md": string,"id": string,"name": string,"slug": string,"sort_order": number,"updated_at": string
                  }
                  ComputedFields: never
                  Insert: {
                    "category_id": string,"created_at"?: string,"description"?: string,"expanded_md"?: string,"id"?: string,"name": string,"slug": string,"sort_order"?: number,"updated_at"?: string
                  }
                  Update: {
                    "category_id"?: string,"created_at"?: string,"description"?: string,"expanded_md"?: string,"id"?: string,"name"?: string,"slug"?: string,"sort_order"?: number,"updated_at"?: string
                  }
                  Relationships: [
                    {
      foreignKeyName: "groups_category_id_fkey"
      columns: ["category_id"]
isOneToOne: false
      referencedRelation: "categories"
      referencedColumns: ["id"]
    }
                  ]
                },"pages": {
                  Row: {
                    "body_md": string,"created_at": string,"id": string,"slug": string,"sort_order": number,"title": string,"updated_at": string
                  }
                  ComputedFields: never
                  Insert: {
                    "body_md"?: string,"created_at"?: string,"id"?: string,"slug": string,"sort_order"?: number,"title": string,"updated_at"?: string
                  }
                  Update: {
                    "body_md"?: string,"created_at"?: string,"id"?: string,"slug"?: string,"sort_order"?: number,"title"?: string,"updated_at"?: string
                  }
                  Relationships: [
                    
                  ]
                },"phoneme_sound_features": {
                  Row: {
                    "created_at": string,"phoneme_id": string,"sound_feature_id": string,"updated_at": string
                  }
                  ComputedFields: never
                  Insert: {
                    "created_at"?: string,"phoneme_id": string,"sound_feature_id": string,"updated_at"?: string
                  }
                  Update: {
                    "created_at"?: string,"phoneme_id"?: string,"sound_feature_id"?: string,"updated_at"?: string
                  }
                  Relationships: [
                    {
      foreignKeyName: "phoneme_sound_features_phoneme_id_fkey"
      columns: ["phoneme_id"]
isOneToOne: false
      referencedRelation: "phonemes"
      referencedColumns: ["id"]
    },{
      foreignKeyName: "phoneme_sound_features_sound_feature_id_fkey"
      columns: ["sound_feature_id"]
isOneToOne: false
      referencedRelation: "sound_features"
      referencedColumns: ["id"]
    }
                  ]
                },"phonemes": {
                  Row: {
                    "character": string,"complement_phoneme_id": string,"created_at": string,"id": string,"position": Database["public"]['Enums']["enum_phoneme_position"],"stroke_segments": (string)[],"updated_at": string
                  }
                  ComputedFields: never
                  Insert: {
                    "character": string,"complement_phoneme_id": string,"created_at"?: string,"id"?: string,"position": Database["public"]['Enums']["enum_phoneme_position"],"stroke_segments"?: (string)[],"updated_at"?: string
                  }
                  Update: {
                    "character"?: string,"complement_phoneme_id"?: string,"created_at"?: string,"id"?: string,"position"?: Database["public"]['Enums']["enum_phoneme_position"],"stroke_segments"?: (string)[],"updated_at"?: string
                  }
                  Relationships: [
                    {
      foreignKeyName: "phonemes_complement_phoneme_id_fkey"
      columns: ["complement_phoneme_id"]
isOneToOne: false
      referencedRelation: "phonemes"
      referencedColumns: ["id"]
    }
                  ]
                },"relation_types": {
                  Row: {
                    "created_at": string,"description": string,"forward_label": string,"id": string,"is_one_to_one": boolean,"is_symmetric": boolean,"name": string,"reverse_label": string,"slug": string,"spelling_rule": Database["public"]['Enums']["enum_spelling_rule"],"updated_at": string
                  }
                  ComputedFields: never
                  Insert: {
                    "created_at"?: string,"description"?: string,"forward_label": string,"id"?: string,"is_one_to_one"?: boolean,"is_symmetric"?: boolean,"name": string,"reverse_label": string,"slug": string,"spelling_rule"?: Database["public"]['Enums']["enum_spelling_rule"],"updated_at"?: string
                  }
                  Update: {
                    "created_at"?: string,"description"?: string,"forward_label"?: string,"id"?: string,"is_one_to_one"?: boolean,"is_symmetric"?: boolean,"name"?: string,"reverse_label"?: string,"slug"?: string,"spelling_rule"?: Database["public"]['Enums']["enum_spelling_rule"],"updated_at"?: string
                  }
                  Relationships: [
                    
                  ]
                },"sound_features": {
                  Row: {
                    "created_at": string,"description": string,"id": string,"name": string,"opposite_feature_id": string | null,"updated_at": string
                  }
                  ComputedFields: never
                  Insert: {
                    "created_at"?: string,"description"?: string,"id"?: string,"name": string,"opposite_feature_id"?: string | null,"updated_at"?: string
                  }
                  Update: {
                    "created_at"?: string,"description"?: string,"id"?: string,"name"?: string,"opposite_feature_id"?: string | null,"updated_at"?: string
                  }
                  Relationships: [
                    {
      foreignKeyName: "sound_features_opposite_feature_id_fkey"
      columns: ["opposite_feature_id"]
isOneToOne: false
      referencedRelation: "sound_features"
      referencedColumns: ["id"]
    }
                  ]
                },"word_examples": {
                  Row: {
                    "created_at": string,"example_id": string,"highlight": string,"id": string,"updated_at": string,"word_id": string
                  }
                  ComputedFields: never
                  Insert: {
                    "created_at"?: string,"example_id": string,"highlight"?: string,"id"?: string,"updated_at"?: string,"word_id": string
                  }
                  Update: {
                    "created_at"?: string,"example_id"?: string,"highlight"?: string,"id"?: string,"updated_at"?: string,"word_id"?: string
                  }
                  Relationships: [
                    {
      foreignKeyName: "word_examples_example_id_fkey"
      columns: ["example_id"]
isOneToOne: false
      referencedRelation: "examples"
      referencedColumns: ["id"]
    },{
      foreignKeyName: "word_examples_word_id_fkey"
      columns: ["word_id"]
isOneToOne: false
      referencedRelation: "words"
      referencedColumns: ["id"]
    }
                  ]
                },"word_groups": {
                  Row: {
                    "created_at": string,"group_id": string,"updated_at": string,"word_id": string
                  }
                  ComputedFields: never
                  Insert: {
                    "created_at"?: string,"group_id": string,"updated_at"?: string,"word_id": string
                  }
                  Update: {
                    "created_at"?: string,"group_id"?: string,"updated_at"?: string,"word_id"?: string
                  }
                  Relationships: [
                    {
      foreignKeyName: "word_groups_group_id_fkey"
      columns: ["group_id"]
isOneToOne: false
      referencedRelation: "groups"
      referencedColumns: ["id"]
    },{
      foreignKeyName: "word_groups_word_id_fkey"
      columns: ["word_id"]
isOneToOne: false
      referencedRelation: "words"
      referencedColumns: ["id"]
    }
                  ]
                },"word_relations": {
                  Row: {
                    "created_at": string,"id": string,"relation_type_id": string,"source_word_id": string,"target_word_id": string,"updated_at": string
                  }
                  ComputedFields: never
                  Insert: {
                    "created_at"?: string,"id"?: string,"relation_type_id": string,"source_word_id": string,"target_word_id": string,"updated_at"?: string
                  }
                  Update: {
                    "created_at"?: string,"id"?: string,"relation_type_id"?: string,"source_word_id"?: string,"target_word_id"?: string,"updated_at"?: string
                  }
                  Relationships: [
                    {
      foreignKeyName: "word_relations_relation_type_id_fkey"
      columns: ["relation_type_id"]
isOneToOne: false
      referencedRelation: "relation_types"
      referencedColumns: ["id"]
    },{
      foreignKeyName: "word_relations_source_word_id_fkey"
      columns: ["source_word_id"]
isOneToOne: false
      referencedRelation: "words"
      referencedColumns: ["id"]
    },{
      foreignKeyName: "word_relations_target_word_id_fkey"
      columns: ["target_word_id"]
isOneToOne: false
      referencedRelation: "words"
      referencedColumns: ["id"]
    }
                  ]
                },"word_sound_features": {
                  Row: {
                    "created_at": string,"sound_feature_id": string,"updated_at": string,"word_id": string
                  }
                  ComputedFields: never
                  Insert: {
                    "created_at"?: string,"sound_feature_id": string,"updated_at"?: string,"word_id": string
                  }
                  Update: {
                    "created_at"?: string,"sound_feature_id"?: string,"updated_at"?: string,"word_id"?: string
                  }
                  Relationships: [
                    {
      foreignKeyName: "word_sound_features_sound_feature_id_fkey"
      columns: ["sound_feature_id"]
isOneToOne: false
      referencedRelation: "sound_features"
      referencedColumns: ["id"]
    },{
      foreignKeyName: "word_sound_features_word_id_fkey"
      columns: ["word_id"]
isOneToOne: false
      referencedRelation: "words"
      referencedColumns: ["id"]
    }
                  ]
                },"words": {
                  Row: {
                    "category_id": string,"created_at": string,"definition": (string)[],"derivation": Json | null,"expanded_md": string,"id": string,"origins": string,"sort_order": number,"spelling": string | null,"updated_at": string
                  }
                  ComputedFields: never
                  Insert: {
                    "category_id": string,"created_at"?: string,"definition"?: (string)[],"derivation"?: Json | null,"expanded_md"?: string,"id"?: string,"origins"?: string,"sort_order"?: number,"spelling"?: string | null,"updated_at"?: string
                  }
                  Update: {
                    "category_id"?: string,"created_at"?: string,"definition"?: (string)[],"derivation"?: Json | null,"expanded_md"?: string,"id"?: string,"origins"?: string,"sort_order"?: number,"spelling"?: string | null,"updated_at"?: string
                  }
                  Relationships: [
                    {
      foreignKeyName: "words_category_id_fkey"
      columns: ["category_id"]
isOneToOne: false
      referencedRelation: "categories"
      referencedColumns: ["id"]
    }
                  ]
                }
          }
          Views: {
            [_ in never]: never
          }
          Functions: {
            [_ in never]: never
          }
          Enums: {
            "enum_category_type": "function"|"content","enum_phoneme_position": "onset"|"vowel"|"coda","enum_spelling_rule": "none"|"x_transform"|"complement","enum_syllable_shape": "V"|"CV"|"VN"|"CVN"
          }
          CompositeTypes: {
            [_ in never]: never
          }
        }
}

type DatabaseWithoutInternals = Omit<Database, '__InternalSupabase'>

type DefaultSchema = DatabaseWithoutInternals[Extract<keyof Database, "public">]

export type Tables<
  DefaultSchemaTableNameOrOptions extends
    | keyof (DefaultSchema["Tables"] & DefaultSchema["Views"])
    | { schema: keyof DatabaseWithoutInternals },
  TableName extends DefaultSchemaTableNameOrOptions extends {
    schema: keyof DatabaseWithoutInternals
  }
    ? keyof (DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"] &
        DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Views"])
    : never = never
> = DefaultSchemaTableNameOrOptions extends { schema: keyof DatabaseWithoutInternals }
  ? (DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"] &
      DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Views"])[TableName] extends {
      Row: infer R
    }
    ? R
    : never
  : DefaultSchemaTableNameOrOptions extends keyof (DefaultSchema["Tables"] & DefaultSchema["Views"])
  ? (DefaultSchema["Tables"] & DefaultSchema["Views"])[DefaultSchemaTableNameOrOptions] extends {
      Row: infer R
    }
    ? R
    : never
  : never

export type TablesInsert<
  DefaultSchemaTableNameOrOptions extends
    | keyof DefaultSchema["Tables"]
    | { schema: keyof DatabaseWithoutInternals },
  TableName extends DefaultSchemaTableNameOrOptions extends {
    schema: keyof DatabaseWithoutInternals
  }
    ? keyof DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"]
    : never = never
> = DefaultSchemaTableNameOrOptions extends { schema: keyof DatabaseWithoutInternals }
  ? DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"][TableName] extends {
      Insert: infer I
    }
    ? I
    : never
  : DefaultSchemaTableNameOrOptions extends keyof DefaultSchema["Tables"]
  ? DefaultSchema["Tables"][DefaultSchemaTableNameOrOptions] extends {
      Insert: infer I
    }
    ? I
    : never
  : never

export type TablesUpdate<
  DefaultSchemaTableNameOrOptions extends
    | keyof DefaultSchema["Tables"]
    | { schema: keyof DatabaseWithoutInternals },
  TableName extends DefaultSchemaTableNameOrOptions extends {
    schema: keyof DatabaseWithoutInternals
  }
    ? keyof DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"]
    : never = never
> = DefaultSchemaTableNameOrOptions extends { schema: keyof DatabaseWithoutInternals }
  ? DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"][TableName] extends {
      Update: infer U
    }
    ? U
    : never
  : DefaultSchemaTableNameOrOptions extends keyof DefaultSchema["Tables"]
  ? DefaultSchema["Tables"][DefaultSchemaTableNameOrOptions] extends {
      Update: infer U
    }
    ? U
    : never
  : never

export type Enums<
  DefaultSchemaEnumNameOrOptions extends
    | keyof DefaultSchema["Enums"]
    | { schema: keyof DatabaseWithoutInternals },
  EnumName extends DefaultSchemaEnumNameOrOptions extends {
    schema: keyof DatabaseWithoutInternals
  }
    ? keyof DatabaseWithoutInternals[DefaultSchemaEnumNameOrOptions["schema"]]["Enums"]
    : never = never
> = DefaultSchemaEnumNameOrOptions extends { schema: keyof DatabaseWithoutInternals }
  ? DatabaseWithoutInternals[DefaultSchemaEnumNameOrOptions["schema"]]["Enums"][EnumName]
  : DefaultSchemaEnumNameOrOptions extends keyof DefaultSchema["Enums"]
  ? DefaultSchema["Enums"][DefaultSchemaEnumNameOrOptions]
  : never

export type CompositeTypes<
  PublicCompositeTypeNameOrOptions extends
    | keyof DefaultSchema["CompositeTypes"]
    | { schema: keyof DatabaseWithoutInternals },
  CompositeTypeName extends PublicCompositeTypeNameOrOptions extends {
    schema: keyof DatabaseWithoutInternals
  }
    ? keyof DatabaseWithoutInternals[PublicCompositeTypeNameOrOptions["schema"]]["CompositeTypes"]
    : never = never
> = PublicCompositeTypeNameOrOptions extends { schema: keyof DatabaseWithoutInternals }
  ? DatabaseWithoutInternals[PublicCompositeTypeNameOrOptions["schema"]]["CompositeTypes"][CompositeTypeName]
  : PublicCompositeTypeNameOrOptions extends keyof DefaultSchema["CompositeTypes"]
  ? DefaultSchema["CompositeTypes"][PublicCompositeTypeNameOrOptions]
  : never

export const Constants = {
  "graphql_public": {
          Enums: {
            
          }
        },"public": {
          Enums: {
            "enum_category_type": ["function", "content"],"enum_phoneme_position": ["onset", "vowel", "coda"],"enum_spelling_rule": ["none", "x_transform", "complement"],"enum_syllable_shape": ["V", "CV", "VN", "CVN"]
          }
        }
} as const
