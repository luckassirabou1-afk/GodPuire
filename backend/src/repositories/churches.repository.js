import pool from "../config/db.js";

class ChurchesRepository {

  /**
   * Liste complète
   */
  async findAll() {

    const query = `
      SELECT *
      FROM churches
      ORDER BY name ASC;
    `;

    const { rows } = await pool.query(query);

    return rows;
  }

  /**
   * Liste publique
   */
  async findPublic() {

    const query = `
      SELECT
          id,
          name,
          short_name,
          city,
          sector,
          logo_url
      FROM churches
      WHERE status='active'
      ORDER BY name ASC;
    `;

    const { rows } = await pool.query(query);

    return rows;
  }

  /**
   * Recherche par ID
   */
  async findById(id) {

    const query = `
      SELECT *
      FROM churches
      WHERE id=$1
      LIMIT 1;
    `;

    const { rows } = await pool.query(query, [id]);

    return rows[0];
  }

  /**
   * Recherche par nom
   */
  async findByName(name) {

    const query = `
      SELECT *
      FROM churches
      WHERE LOWER(TRIM(name)) = LOWER(TRIM($1))
      LIMIT 1;
    `;

    const { rows } = await pool.query(query, [name]);

    return rows[0];
  }

  /**
   * Vérifie si une église existe
   */
  async existsByName(name) {

    const query = `
      SELECT EXISTS(
          SELECT 1
          FROM churches
          WHERE LOWER(TRIM(name)) = LOWER(TRIM($1))
      ) AS exists;
    `;

    const { rows } = await pool.query(query, [name]);

    return rows[0].exists;
  }

  /**
   * Création
   */
  async create(church) {

    const query = `
      INSERT INTO churches(

        name,
        short_name,
        registration_number,
        phone,
        email,
        country,
        city,
        sector,
        address,
        logo_url,
        description

      )

      VALUES(

        $1,$2,$3,$4,$5,
        $6,$7,$8,$9,$10,$11

      )

      RETURNING *;
    `;

    const values = [

      church.name,
      church.short_name,
      church.registration_number,
      church.phone,
      church.email,
      church.country,
      church.city,
      church.sector,
      church.address,
      church.logo_url,
      church.description

    ];

    const { rows } = await pool.query(query, values);

    return rows[0];
  }

  /**
   * Modification
   */
  async update(id, church) {

    const query = `
      UPDATE churches

      SET

      name=$1,

      short_name=$2,

      registration_number=$3,

      phone=$4,

      email=$5,

      country=$6,

      city=$7,

      sector=$8,

      address=$9,

      logo_url=$10,

      description=$11,

      updated_at=CURRENT_TIMESTAMP

      WHERE id=$12

      RETURNING *;
    `;

    const values = [

      church.name,
      church.short_name,
      church.registration_number,
      church.phone,
      church.email,
      church.country,
      church.city,
      church.sector,
      church.address,
      church.logo_url,
      church.description,
      id

    ];

    const { rows } = await pool.query(query, values);

    return rows[0];
  }

  /**
   * Changement de statut
   */
  async changeStatus(id, status) {

    const query = `
      UPDATE churches

      SET

      status=$1,

      updated_at=CURRENT_TIMESTAMP

      WHERE id=$2

      RETURNING *;
    `;

    const { rows } = await pool.query(query, [status, id]);

    return rows[0];
  }

  /**
   * Suppression
   */
  async delete(id) {

    const query = `
      DELETE
      FROM churches
      WHERE id=$1;
    `;

    await pool.query(query, [id]);
  }

}

export default new ChurchesRepository();